Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798596842;
	b=n7/6u92OFLM/+1v7JSYROMv9eI6BYhbCnaEfvARXR5fnSoEvdRUfk8+Oxg2lkmE7XoxS
	 E51/P4kkzUmveKjhSYUun/dfVGVX/pZDeTYpQbQq6tPMLBo/tvhIyg6VhWAsRrTRBC4De
	 MoXLHofFc6V45JjswizsoWaaB2K5f++5gNMyBhdJxF71R8itWQg1bY7oGIYNB7ZRMPF0I
	 wjTCcVQ732KyUWzBx/0cdLfA27z2OAJY7N+LI7mf2Vdj2eR+mXCYEpYmiVnCb9irYHS5u
	 C6hDR6jKin8V3gHRdQR7HeRyQqDACud1nScYHVkbnCBIRcypsq2rz6rUr77vvw6Yg5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596842;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qXinlnbfxj5XAo/ZqKsMLh2/8wA+hfJS4Vyi/hBeovs=;
	b=PT3zD7ZuBFI1oLaGOWyotULddvm8R+KoyZUcTQTHt8kVb5BNq87l4R14ldmVsXm6RRHx
	 l1+bOQO1kdqkrMzskQNBLNfCy21zKhnf2degojd9jWAODfRI0G4JsLtAo7ca5frnIkggk
	 +6Zwu7Ez4Co/IhgTb9M9RVHLGvdaxsyJsATaJfjK+e0eoi3H05h555eGTJnjC2c5JmODm
	 SnM3UrhIcHH7dMMSfEzaIcdZfPWQwHGS/yyI9ZS1hOonil6haqCkY2dflIKOoNPWhXTfG
	 e7kR3abA/gvU92FMYgqWPkPWwa1sM3Oq7Qz8wmbUiPA5jzlHxRU7Os3veZuT9lhvQLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9u+J0j5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E2A606A684
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 02:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9u+J0j5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B17011F000D9;
	Wed, 30 Dec 2026 02:14:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798596842;
	bh=qXinlnbfxj5XAo/ZqKsMLh2/8wA+hfJS4Vyi/hBeovs=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=P9u+J0j5zeNADXK4EQql8Oshh3tjA6GTpFDFAfw2F9JpcV0WfOfJUpPt/eQGWnsjT
	 ks+pMCJoqGmKw+RwkcLHX6LdKi9TLU1yvyhesh34GyMPrM8TtL7zaB8HabWJr9gFTn
	 zTA6ql52P7HwFg9EtOA3+1r6ya/veXN1topkQWdpkdHZ+UXJyp3a5kSdItDxIMV7h0
	 z85Mb/PAim4DSd0xUg6STdzVvGmagBFpLfzZ1+95tEncN1PVifxiQK0R3htfTO175X
	 H3+6ziAOcjzCtSuHDO8QU+d7sojdq9JdCSJgzIcwFuCKYDTHii8KhuRiWcA1/9OjS6
	 0Da3OAOSjHZiA==
From: Damien Le Moal <dlemoal@kernel.org>
To: "Martin K . Petersen" <martin.petersen@oracle.com>,
	linux-scsi@vger.kernel.org
Subject: [PATCH v3 1/5] scsi: sd: fix cache_type_store() race with sd_read_cache_type()
Date: Wed, 30 Dec 2026 11:13:55 +0900
Message-ID: <20261230021359.617093-2-dlemoal@kernel.org>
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

cache_type_store() and sd_read_cache_type() may both set a SCSI disk WCE
and RCD flags without any mutual exclusion. Since sd_read_cache_type() is
called with the disk queue limits locked (after a call to
queue_limits_start_update()), move setting WCE, RCD and cache_override in
cache_type_store() under the same queue limits lock, after calling
queue_limits_start_update().

Fixes: 1122c0c1cc71 ("block: move cache control settings out of queue->flags")
Cc: stable@vger.kernel.org
Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
---
 drivers/scsi/sd.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index 92e20b2d72c1..b38c05e6bad4 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -275,12 +275,14 @@ cache_type_store(struct device *dev, struct device_attribute *attr,
 	int ct, rcd, wce, sp;
 	struct scsi_disk *sdkp = to_scsi_disk(dev);
 	struct scsi_device *sdp = sdkp->device;
+	struct request_queue *q = sdkp->disk->queue;
+	struct queue_limits lim;
 	char buffer[64];
 	char *buffer_data;
 	struct scsi_mode_data data;
 	struct scsi_sense_hdr sshdr;
 	static const char temp[] = "temporary ";
-	int len, ret;
+	int cache_override, len, ret;
 
 	if (sdp->type != TYPE_DISK && sdp->type != TYPE_ZBC)
 		/* no cache control on RBC devices; theoretically they
@@ -290,33 +292,33 @@ cache_type_store(struct device *dev, struct device_attribute *attr,
 
 	if (strncmp(buf, temp, sizeof(temp) - 1) == 0) {
 		buf += sizeof(temp) - 1;
-		sdkp->cache_override = 1;
+		cache_override = 1;
 	} else {
-		sdkp->cache_override = 0;
+		cache_override = 0;
 	}
 
 	ct = sysfs_match_string(sd_cache_types, buf);
 	if (ct < 0)
 		return -EINVAL;
 
+	lim = queue_limits_start_update(q);
+
 	rcd = ct & 0x01 ? 1 : 0;
 	wce = (ct & 0x02) && !sdkp->write_prot ? 1 : 0;
 
+	sdkp->cache_override = cache_override;
 	if (sdkp->cache_override) {
-		struct queue_limits lim;
-
 		sdkp->WCE = wce;
 		sdkp->RCD = rcd;
-
-		lim = queue_limits_start_update(sdkp->disk->queue);
 		sd_set_flush_flag(sdkp, &lim);
-		ret = queue_limits_commit_update_frozen(sdkp->disk->queue,
-				&lim);
+		ret = queue_limits_commit_update_frozen(q, &lim);
 		if (ret)
 			return ret;
 		return count;
 	}
 
+	queue_limits_cancel_update(q);
+
 	if (scsi_mode_sense(sdp, 0x08, 8, 0, buffer, sizeof(buffer), SD_TIMEOUT,
 			    sdkp->max_retries, &data, NULL))
 		return -EINVAL;
-- 
2.98.0

