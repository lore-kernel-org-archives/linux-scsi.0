Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798521425;
	b=Q15E/Pm4/p2+HrFHa4qZ5OpqqE94ujUoX2DTm89ZgDQlTD1u4TEzXGiM8UJJutH7uHTm
	 DW7UjgB7fslh3tD7juJ/LAFLluPROQhraNDBj90SgWNC1mbBIAcnz2X2aJF+Qt0wpksIm
	 Iz+/LLdnGQ2t9WkXFIoFv4rHzEDUmfqzOr3Me8dFYWLa30cnIr5YegsNw+tnrEwIuxeMY
	 bRyyF5D6/I5C+loUoo7xKh+oQa/Wwq+BgPQtZIStVpH1Nw8UMpUmtwABLkqQOgm3UMBVI
	 gLQ5JeAS8AnKq+08gkRz3CzfH+RpCLiYh/nOZPpKsut6lZ+fxHM+78rHvx+tO+WyYlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521425;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=f0aNmE8VFEqQ+U931407bAc/tHJLuRVnCOYRdoqFSdQ=;
	b=yHfsZ1nMpy4eoboxoIco/3CMm7O3SRcehxUg35LLeCUDv4eVgVzALHvpDrv2MqRFnapI
	 hH0KsWFgkkkkBAuak7Yx/wrptAZQpNVqR6j0QgFDLrQ3jnJzO5rrEdrmoUd7DDa2u27Y5
	 wvs6cOLrnjYso+WkYJgobKfcD6zPmAKGFO+TqrCj1pPPnCQUVmfD7K+0kWmoIaBYZhWKv
	 BCHu6035CE886sxWCmda+FaRDRUVS9TonzggQfHnZiynSBHylNZLE+i4nwIasLqAxA8EV
	 RgPD21xTZhlp5Lt9MirbRg3fMPRHTddjWeyd/ARfj8F0zY6fna6zsAGyA10My1Io8Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M+3v//4P";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE6F606A335
	for <linux-scsi@vger.kernel.org>; Tue, 29 Dec 2026 05:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+3v//4P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3166C1F000DA;
	Tue, 29 Dec 2026 05:17:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798521425;
	bh=f0aNmE8VFEqQ+U931407bAc/tHJLuRVnCOYRdoqFSdQ=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=M+3v//4P+7gNaBIv2Y4sdeoPmjUxcG0lR1abtXn7Mr2v32JgqdbMgV9EGl2lsCSck
	 H+EZydluDDJRm6wiQcBsy8r2evMxe4RRIttLL6V6mruSYFK3ovCxSqRT85eAT1T/lP
	 65pqZ6OybdLiOq+IXTR/8yiXRADdBLweFocpT+lGqSU+aC/Wx+QCFabgJY2+dR1zt5
	 0wonGA1vuDeh+Pt4p8DxvdDFrPhlc4DYWkpAL3qvu/TKu0fkgRlIRXzMqQeWhAEwoA
	 AehTaINGzgN80ldsYL6OAA3zVlx5M+lnckhIEQZAwCqGjzT/3ZrRCGQLyUEiu/gwO8
	 AS5RV5ePCyvsQ==
From: Damien Le Moal <dlemoal@kernel.org>
To: "Martin K . Petersen" <martin.petersen@oracle.com>,
	linux-scsi@vger.kernel.org
Subject: [PATCH v2 1/5] scsi: sd: fix cache_type_store() race with sd_read_cache_type()
Date: Tue, 29 Dec 2026 14:16:58 +0900
Message-ID: <20261229051702.297405-2-dlemoal@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229051702.297405-1-dlemoal@kernel.org>
References: <20261229051702.297405-1-dlemoal@kernel.org>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

cache_type_store() and sd_read_cache_type() may both set a SCSI disk WCE
and RCD flags without any mutual exclusion. Since sd_read_cache_type() is
called with the disk queue limits locked (after a call to
queue_limits_start_update()), move setting WCE and RCD in
cache_type_store() under the same queue limits lock, after calling
queue_limits_start_update().

Fixes: 1122c0c1cc71 ("block: move cache control settings out of queue->flags")
Cc: stable@vger.kernel.org
Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
---
 drivers/scsi/sd.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index 92e20b2d72c1..2c1e74896778 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -305,10 +305,9 @@ cache_type_store(struct device *dev, struct device_attribute *attr,
 	if (sdkp->cache_override) {
 		struct queue_limits lim;
 
+		lim = queue_limits_start_update(sdkp->disk->queue);
 		sdkp->WCE = wce;
 		sdkp->RCD = rcd;
-
-		lim = queue_limits_start_update(sdkp->disk->queue);
 		sd_set_flush_flag(sdkp, &lim);
 		ret = queue_limits_commit_update_frozen(sdkp->disk->queue,
 				&lim);
-- 
2.98.0

