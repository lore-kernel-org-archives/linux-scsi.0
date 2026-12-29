Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798521426;
	b=tUjofpmrKbA8VxJ405BG6jmaF17Sj8fWgxEY25R/pVXXDlv+terNZv1ucwMoNZS6kERE
	 tF/DfKLmO8eAV92+cQL2xOgqMqDIrI7rscYMTnckHnl6WKWxpAdjLOEnT/8ttTZvvNpTm
	 llnIx9+p0FE4RG0e6eq/2GjPbbgscWfEpIXZZsjJ9yPby/kcAsc6eEikHnGGhyiHEgS12
	 piAfMsKzn2F6s2FNgt5TtRo8Mp+o9Tg47jrVjwOvTPd/QJD+wiSNRnr0n2CBcO0YWgQgy
	 NG3gNPEeJEyYLr0eEtPxtuF86PjK1OnS5RdP83xuXl+QMnmEeT7GfonAVb7yCZ1aEag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521426;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mQq9frEUVYb/hdOVttmuBdjvqxcms+aLQ17Hhj7VLI8=;
	b=r+4V9FL2aYy8ftC745FsxRmCGqbhR6/R0POAafXm/QTQcJfHxk3fyW/rbSmfoYEh+zkx
	 oeciQ2kNz7RgL8mq9EwbAtSMonQvO9z6TcZxalLeMPU4m7Yh7pmIGy0MjXrwhKoPYLhqB
	 m9ljLJM9AwnsOoOVJHO3F2GtwJQPzWoYNQEdDoUodThr5CbYo1byhmiGotHu28uCSaqUP
	 UeCr1XKA8HJ0es9ILMn0WzZeX0yp5WX07o3gjHyxEGEGqJ1QFgYukZHyiuMqEMXttmw0J
	 Wr7nflq3954+c5z+IciOVQVSKYED0Ad6yJZiNgE0Bb9JSpVO/DFLEyFSBlJqoLWOWcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmzawOEq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67EFE606A68B
	for <linux-scsi@vger.kernel.org>; Tue, 29 Dec 2026 05:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmzawOEq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C89121F000DA;
	Tue, 29 Dec 2026 05:17:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798521426;
	bh=mQq9frEUVYb/hdOVttmuBdjvqxcms+aLQ17Hhj7VLI8=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=AmzawOEqUIHBOiuT6AKnnTDjurvOVYX7CRlYNhuItBx0BdrbSSFhRfMykTLZ9okSA
	 DBhynNg03ZfdluiCRnIy8P0TX05rSVNpV6kWPZDXn7bc66O/lJtP+TZM5tAryqzz6E
	 CzGAwyqYVANb3LHHGWzp0mMO+KTI3g05UuPmx56epobjGSf72yHSz4uMyeo4CceprR
	 etup9Hv2JPsRlyj2+kbmsU1kH4tqO7TLWISgpmwm+mpTrfqw5xfSbPsKaSkwOQ/7r3
	 1rt/Fs174dBnVQ+PchEnCTHuqWMXQnJyBQycxQVBBa8fzYoaPxaarGlyUAUQpuy+oO
	 i5NVTdH3/0iXQ==
From: Damien Le Moal <dlemoal@kernel.org>
To: "Martin K . Petersen" <martin.petersen@oracle.com>,
	linux-scsi@vger.kernel.org
Subject: [PATCH v2 2/5] scsi: sd: fix race between max_write_same_blocks_store() and sd_revalidate_disk()
Date: Tue, 29 Dec 2026 14:16:59 +0900
Message-ID: <20261229051702.297405-3-dlemoal@kernel.org>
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

Setting of a SCSI disk write same support (no_write_same and max_ws_blocks
fields of struct scsi_disk) may be done from max_write_same_blocks_store()
or from sd_config_write_same() in the context of sd_revalidate_disk(). In
the latter case, sd_config_write_same() is called with the disk queue
limits locked after calling queue_limits_start_update(). Move the changes
to no_write_same and max_ws_blocks in max_write_same_blocks_store() under
the same limit lock to avoid races.

Fixes: 804e498e0496 ("sd: convert to the atomic queue limits API")
Cc: stable@vger.kernel.org
Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
---
 drivers/scsi/sd.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index 2c1e74896778..83a0e091c043 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -743,14 +743,13 @@ max_write_same_blocks_store(struct device *dev, struct device_attribute *attr,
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

