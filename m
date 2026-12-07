Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641075;
	b=DRgPjJ1M04BA8zFVK8GnVNvokMBmjuDHIHt3iyiWC/6jGmUkmfqs1g25X64AaDmQQOFX
	 Uxf/ZCquJlyvvDNFx5f/lItvWmTMRATTZfcdPeVE3r+wW2bODhbJsHRlyM2E06l5FS9k9
	 0ZOHsRS4T57UahpuLUp5rVoqyNJt/hkxdpC168hAJAL4xpIdcHfJ1QxtHRvIBSKXCRQob
	 vH9J2+hqfmZ8/ly/IhHf7iCRrYx0zwQQJiV1OPBXhiRymqMM7I79xuYk/jYsrRpamCFPQ
	 nkJ2UX3MzhTSURZ7EZN61uWh/nsDy6N+7wDKRZlHBN1M85yUNJFL8NIHI5HfbGDAUwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641075;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OZaPwhfb5+PsG47pfwlk+8GP2AhuuPOitJUltgde7gg=;
	b=f/cDH1Ca6ShGOpMD4n+xEjqMh6eKvNQNQGKVhoiUbubbY/Skq9c89bwfFPioiIUwilG2
	 2d8HuUYzn/5wDB15nsdMo3RUl6VN8a0Bja7z71G63+0vaoEFaaXVKqu1xNDd8YaO0quSD
	 rQWc8qnglgZ24FudyTvL6an3lyvAvT0hd+NLvLOrC2x7z35vK9CSsv+oFSziZhey/slRY
	 9dqNC0fbxGcDfge3g/EcE/NI55iyDi+OopFVfufR3RFUPQHULy0MNrP8dqBQEcEh2IiWq
	 XEj9osJCmqED8jtpPTru4niBTyZMoDZ05VC6UAVJ0DrNwtoObzsyXSIgj9OYWTVRBvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V9fjSfPh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803E2606A31D;
	Mon,  7 Dec 2026 10:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V9fjSfPh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAB1A1F00A12;
	Mon,  7 Dec 2026 10:57:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641075;
	bh=OZaPwhfb5+PsG47pfwlk+8GP2AhuuPOitJUltgde7gg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V9fjSfPhRQrLOOQvF4/OVjdGNnn1+nha8q88MNmwamH3jOVJ2xTyAMkg0ns3m3hCK
	 Xnq1ZlcCuT+ZtXhoJ0XwSIKxoY0NrVTq5dwJZRBxgYdsYMFEBZKsjPHJCtOZSf2hnX
	 IWyIgV8zmmKpEZ/t+EEeB1nbPcJBxMXjUB1Oz4sZy95WcQIDKoABXkA7zwUy6aWAQN
	 kZfKXe5hjldFRaWy1XHZ94Ng+7CggGyCnKkp/T5ekHlZSM/9LAgKiCxoIFLeatxWQj
	 mZNdKtRNXTJyiJCTqT6j8VoHBGsvN+zI2KqcEL2CVaaoHlFNqtEpcnLY5Ff/S5nF6G
	 c3rZSGTIrTqUA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Douglas Gilbert <dgilbert@interlog.com>,
	linux-scsi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 01/10] scsi: scsi_debug: Mark COMPARE AND WRITE as a write access
Date: Mon,  7 Dec 2026 10:56:42 +0000
Message-ID: <20261207105742.2643076-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207105742.2643076-1-lee@kernel.org>
References: <20261207105742.2643076-1-lee@kernel.org>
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

resp_comp_write() modifies emulated media blocks, yet passes false for
the write parameter of check_device_access_params().  Passing false
skips both software write-protection checks and ZBC sequential-write
validation, allowing COMPARE AND WRITE commands to mutate read-only
or write-protected devices.

Move check_device_access_params() under sdeb_meta_write_lock(sip), pass
true for the write parameter so ZBC zone state checks and implicit zone
opens are properly serialised, and advance the write pointer with
zbc_inc_wp() after comp_write_worker() succeeds on zoned devices.

Fixes: 9447b6ce944b ("scsi: scsi_debug: Implement support for write protect")
Closes: https://sashiko.dev/#/bug/linux-0b24b1f8-28c0-4efa-915b-66147893a0f1
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/scsi/scsi_debug.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
index f64cd701d64b..ef679ee85708 100644
--- a/drivers/scsi/scsi_debug.c
+++ b/drivers/scsi/scsi_debug.c
@@ -5725,9 +5725,6 @@ static int resp_comp_write(struct scsi_cmnd *scp,
 	    (cmd[1] & 0xe0) == 0)
 		sdev_printk(KERN_ERR, scp->device, "Unprotected WR "
 			    "to DIF device\n");
-	ret = check_device_access_params(scp, lba, num, false);
-	if (ret)
-		return ret;
 	dnum = 2 * num;
 	arr = kcalloc(lb_size, dnum, GFP_ATOMIC);
 	if (NULL == arr) {
@@ -5745,6 +5742,9 @@ static int resp_comp_write(struct scsi_cmnd *scp,
 			    dnum * lb_size, ret);
 
 	sdeb_meta_write_lock(sip);
+	retval = check_device_access_params(scp, lba, num, true);
+	if (retval)
+		goto cleanup_meta_unlock;
 	sdeb_data_write_lock(sip);
 	if (!comp_write_worker(sip, lba, num, arr, false)) {
 		mk_sense_buffer(scp, MISCOMPARE,
@@ -5756,8 +5756,11 @@ static int resp_comp_write(struct scsi_cmnd *scp,
 	/* Cover sip->map_storep (which map_region() sets) with the meta lock */
 	if (scsi_debug_lbp())
 		map_region(sip, lba, num);
+	if (sdebug_dev_is_zoned(devip))
+		zbc_inc_wp(devip, lba, num);
 cleanup_unlock:
 	sdeb_data_write_unlock(sip);
+cleanup_meta_unlock:
 	sdeb_meta_write_unlock(sip);
 cleanup_free:
 	kfree(arr);
-- 
2.56.1.915.g69d5ec7298-goog

