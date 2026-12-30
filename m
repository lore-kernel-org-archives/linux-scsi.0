Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798596843;
	b=ZRw+A+wBZqe8pjDMUHfAaUCkpHFhd0A2weV0W0OBIgs7o/sO1COF+AOXDat34nT8xiCY
	 //oxtYbNjC1zdp5GfpI7pEaMzV9xx8bGthbrGAAQ5tAUMEARnfdv9SZBu6TXveE4IiQC8
	 MOSGs2I87GgDq+1blwOzoW27AVH1lau8MJpalHVyy2lZHeUzhyDpKA56cOHh0b08cOawA
	 mi1e/mFH/HjNq5hhLEAEy2rmhyNFcrPpWomjBEE46LKFZt5TsGFjPEx0sC2t19fIez21x
	 eQUNHJ1GFsbrXAn+iZHke7a19LtsEsK2zUb+WWSflN8CMmDR2ohXQlQE/QxuXWcaXMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596843;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=m72PVsa/oZLI19ObRT1LPgiTHgzagJua24I/clp67jY=;
	b=KH9rrTJdb/ub84rt2Nd6CWKrNAHBvq2NdICTjOJMZtrDFi12flITbn3fQn1gSlI6L+8c
	 Iysa8dLTW0Ui+AMzFu+tP5WQsbM7jzUod7yIv+ufYLILpgHz2mpFjhpxeIQSNMAXT2K5g
	 qQ0AmDyJEiGzRTbNVuLmmISnwFD3R+Uc6BFvMO+V6vseg3iItc1odF2vJz1RwWrEJRYWs
	 5jyY6xlGNDin8IQkD/DJFLaTgduFfjGq4fEFXGq42sG3KKQA5z2xB2pxBF1a5A1h70T0S
	 CU9gp70HwP5/xKYy21RIq9sAwAE4Gmyzt301o2vzKB/FRc3xv8wKQ9hiw3NTF6f53ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xa0LrWyo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14DDE606A68B
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 02:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xa0LrWyo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 703E41F000DC;
	Wed, 30 Dec 2026 02:14:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798596842;
	bh=m72PVsa/oZLI19ObRT1LPgiTHgzagJua24I/clp67jY=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Xa0LrWyowKH1EL2VTIMT3OeoXgfZboT4ACNEUMuj2JUZFYZfVpWg7kJ4b3FXmJ0wQ
	 P/iHFRYAiQZ5j5ZYhOjcN9X6y3Wv34QJwOGCgmuBYmgjr8efb29eaPuQUp6wP6js/P
	 xLJ3WMwupsgmwyOZ5g1CCKy9JikTAna/1+4LA/xryOnDV2d7ntjgHQR/qLkb6XZ9qF
	 rC336sw3f3xEDKqoAm7BvM+uVfDbLWMkutTAgmZXjFUG76V2odCSMcGear4GvxJ0eG
	 utP9e7KQB2PKLcOWYDXJd6vZwVas5UZlS+o93bhE5ebroZTjs7i4YXjD5s0HAh/uph
	 zoH6trBzp59nQ==
From: Damien Le Moal <dlemoal@kernel.org>
To: "Martin K . Petersen" <martin.petersen@oracle.com>,
	linux-scsi@vger.kernel.org
Subject: [PATCH v3 2/5] scsi: sd: fix race between max_write_same_blocks_store() and sd_revalidate_disk()
Date: Wed, 30 Dec 2026 11:13:56 +0900
Message-ID: <20261230021359.617093-3-dlemoal@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230021359.617093-1-dlemoal@kernel.org>
References: <20261230021359.617093-1-dlemoal@kernel.org>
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

Setting of a SCSI disk write same support (no_write_same field of struct
scsi_device and max_ws_blocks field of struct scsi_disk) may be done from
max_write_same_blocks_store() or from sd_config_write_same() in the
context of sd_revalidate_disk(). In the latter case,
sd_config_write_same() is called with the disk queue limits locked after
calling queue_limits_start_update().

Move the changes to no_write_same and max_ws_blocks in
max_write_same_blocks_store() under the same queue limits lock to avoid
races.

Fixes: 804e498e0496 ("sd: convert to the atomic queue limits API")
Cc: stable@vger.kernel.org
Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
---
 drivers/scsi/sd.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index b38c05e6bad4..d4bb5a23ead3 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -746,14 +746,13 @@ max_write_same_blocks_store(struct device *dev, struct device_attribute *attr,
 	if (err)
 		return err;
 
-	if (max == 0)
+	lim = queue_limits_start_update(sdkp->disk->queue);
+	if (max == 0) {
 		sdp->no_write_same = 1;
-	else if (max <= SD_MAX_WS16_BLOCKS) {
+	} else if (max <= SD_MAX_WS16_BLOCKS) {
 		sdp->no_write_same = 0;
 		sdkp->max_ws_blocks = max;
 	}
-
-	lim = queue_limits_start_update(sdkp->disk->queue);
 	sd_config_write_same(sdkp, &lim);
 	err = queue_limits_commit_update_frozen(sdkp->disk->queue, &lim);
 	if (err)
-- 
2.98.0

