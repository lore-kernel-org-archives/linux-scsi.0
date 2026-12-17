Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530655;
	b=t+9tkf2SLSoSV++2aJCeJsPencoBYeYbkUjH4HYMnJFpjNCkfaW2GcOvH8EDMlbrTXR2
	 g/y+3RIcVVetkJaR+IITzJxZOmQz3PHl55jBk1zZ7rjWP7sLWyBaa2DdL3CLjhxDbRiyc
	 9KDLyEvnlftVzRXaH2ePJ9fonm580N1Kni0HTxiWMIUDS6VNYjuaL1CeUzV/9gj/s9YGI
	 TWTNJb+3xAOBaiJuTsmAh+fe32j4Iy9aB0zF32iU66PR3wqUGxDz3/w+OCzzFiw3BTSrX
	 QjY3VYH2Eh+FyYW9OzMEXllR6hKz/yzfA5XZ4OCFnS+wtTNUhO08dnZ5mflZrkkrcDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530655;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NHNn9a3X2hjUxyHpIRSlF9+3KvIQlnnrs+pPSXxv6Bw=;
	b=soNncigd1AHDmfA06Z9ayU9Jzln0rrgha1jLTJ5nWq6w+CqyZy8V+9jh1yV+8SPtmCpb
	 xCUfBY5WZ5OtoavPWVwyYHUWeAqJuXRjBqfXbrIdVMGy1mOY4MKlcZsUtcspVH+fswQjC
	 XMWc5i0DnUqV8whAXhgR5pABAWW4ycznKY+9JVq9nO30x8NlHv+w2+ar6qocRRUKvsKmm
	 3QmUKvWNCuBYOFPAYwwnbFdqEha8x2sw4UVwB3wyssoaEHRZNLb04YsnZP1Z8HWlpVbLQ
	 Fed3QUfT86VovpupVIEfuxUmfc21QaMQWH5YwuhQHQOYxC7dE+qJo7t41fkMfy6JX3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDY2SgXt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D2C5606A323;
	Thu, 17 Dec 2026 18:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDY2SgXt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C0DC1F000D9;
	Thu, 17 Dec 2026 18:04:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530655;
	bh=NHNn9a3X2hjUxyHpIRSlF9+3KvIQlnnrs+pPSXxv6Bw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KDY2SgXtnZ4BShQNg/I+xtlJriykx09ZrmSZ9tQKpsyOGfJGYdn0B8SowqPWTYJpg
	 oYjEBHm93WmtXWIABl2mcmR7ZFtlvu/NZ70io3qIF3hoKH4fuSvkPTP4IcAMtVklhy
	 CqiL140PNdNX/2MtNG3kVJag2xvJ4tvmgzwPbV3rBFybjZdqhxVke5HFqWUHWxAZ0g
	 t59L16kI/rqbK1Lfnz5gG2GX//tB8vIUBJVampLAguWHcuzpWOiNGWaXEM/Wk73yI5
	 R3Vy6yP6wt/nwtUfedw9qyenlQeGcm2hfDX2GbdaQSynT8iWU8aPQUu4fiVZhN4QxM
	 e8SslJajFkiYQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Sathya Prakash <sathya.prakash@broadcom.com>,
	Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
	Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>,
	Ranjan Kumar <ranjan.kumar@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	MPT-FusionLinux.pdl@avagotech.com,
	Chaitra P B <chaitra.basappa@broadcom.com>,
	MPT-FusionLinux.pdl@broadcom.com,
	linux-scsi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH v3 07/12] scsi: mpt3sas: Only insert PRP chain entry when more data pages remain
Date: Thu, 17 Dec 2026 18:01:48 +0000
Message-ID: <20261217180314.3449707-8-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <20261217180314.3449707-1-lee@kernel.org>
References: <20261217180314.3449707-1-lee@kernel.org>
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

The page-boundary check in _base_build_nvme_prp() unconditionally writes
a chain pointer into the final slot of a PRP page without checking
whether more than one page of data remains.  When the final data page
lands in the last slot of a PRP page, a bogus chain pointer is written
there and the final data entry is written past the end of the PRP page,
corrupting adjacent memory in single-page PCIe SGL allocations.

Only insert a PRP chain pointer when length > ioc->page_size, matching
mpi3mr_build_nvme_prp().

Fixes: aff39e61218f ("scsi: mpt3sas: Added support for nvme encapsulated request message.")
Cc: stable@vger.kernel.org
Suggested-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - New patch in v2 as suggested by Bart Van Assche

 drivers/scsi/mpt3sas/mpt3sas_base.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.c b/drivers/scsi/mpt3sas/mpt3sas_base.c
index f1f99bef7e5c..1b70bee3a4f3 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_base.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_base.c
@@ -2346,7 +2346,7 @@ _base_build_nvme_prp(struct MPT3SAS_ADAPTER *ioc, u16 smid,
 		 * page boundary - prp_size (8 bytes).
 		 */
 		page_mask_result = (prp_entry_dma + prp_size) & page_mask;
-		if (!page_mask_result) {
+		if (!page_mask_result && length > ioc->page_size) {
 			/*
 			 * This is the last entry in a PRP List, so we need to
 			 * put a PRP list pointer here.  What this does is:
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

