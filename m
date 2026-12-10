Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908358;
	b=OUMkEPuu1X//V7EqK70l2EEgB/Gh0LQxZvRYWb/jGeu+WVughEBV2ySrfUcE4Ly+y64B
	 ChVaWAdSak/emqGXZ6OE9X1As2rV6zQOEi3yxKC/nEoLD5epjF6oi5hRyuLrf9/zfZAx6
	 oM/tphVDxI14YcpOBxkN9SYrwI401ex4DVBkgq665t2dswUDRl9ldPhPlffsPbnQQmv2p
	 DmfOSDuFEBiJSFvZa/qXq2ym5NQtCkMEc925cqCjUx7Is1V2D278bovwWQ9QoGuPOEGSC
	 Vp92CYmlsShzKNvsD7QqgcuMOy7hAYpdjBTj772gWnEh05SoNCj6W4RPoVCoJHcHlvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908358;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=T9rDofXd+1In1y6UIqtgGwbXIBo8yCcIYDjjceh7cqY=;
	b=RrTRLtUnOoe2ie4C4pCtg3Lx0MIEVvdSd2kwJhOCkVMOlwwWN+sh9jlgADbHSfbTSNXC
	 6fruOx5eQu24YunCeDdpsL+5jPtlK2eY4un/nUskNClQMDtziYJc1sHxIoonF4Mtonsd7
	 vUq46C1rR3n1lnm1JY3Fqnl8Uj9fRnBbJ+5Xjcyud2/l/PJgUZ8nP8ZbL4iao1MCeKWQb
	 IPKe6kBdSgshhtSYk6ObR/W6cEctwRpYa/NGS36OLu/un28/F+iGMYnT974WC6fSQkNht
	 1hYg/n1u5wlpMcUYFYHO/dFnAbaOuHdDZl7QCvc8dTmZQrk5Ap2tlHgmvd7LxkhDn+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Zx/ShA0M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4EC606A334;
	Thu, 10 Dec 2026 13:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zx/ShA0M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45AAA1F00A06;
	Thu, 10 Dec 2026 13:12:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908358;
	bh=T9rDofXd+1In1y6UIqtgGwbXIBo8yCcIYDjjceh7cqY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zx/ShA0MNjs7TiB8QVpx2w9XZ9XlhEo9xxChRzW/9X224aiZKuSZargYkRlA5wf6N
	 HUrSYakI+rmzisUj2vyJTfdlH/UVoImPjaCRtnoG7CH8FipSZ9RcdZnOtv6qVYhT8v
	 qNwFkd5GrjR2MJZ2XkOWnJeC/mikoTe+rDpqJ2iHTY4stJVKyvIzLBVfolNnMO1YCH
	 eKP6APK+7ByPJmQW6/JVEWsrZnAW2S3F2xJ/EQItRelkGluu9qdH3h0CC3KWhyIDM8
	 yOCEqrIp6GhyXRvvA8ERP5hnKOoIbmm5GwCxOrfSJDlFJEaPVoQMsvpmm8+nWv58JJ
	 lZ9ZLGHIflhLg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Douglas Gilbert <dgilbert@interlog.com>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 01/12] scsi: scsi_debug: Mark COMPARE AND WRITE as a write access
Date: Thu, 10 Dec 2026 13:11:10 +0000
Message-ID: <20261210131226.2354828-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210131226.2354828-1-lee@kernel.org>
References: <20261210131226.2354828-1-lee@kernel.org>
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
index 8fe37cc0be4e..7920de867b0a 100644
--- a/drivers/scsi/scsi_debug.c
+++ b/drivers/scsi/scsi_debug.c
@@ -5759,9 +5759,6 @@ static int resp_comp_write(struct scsi_cmnd *scp,
 	    (cmd[1] & 0xe0) == 0)
 		sdev_printk(KERN_ERR, scp->device, "Unprotected WR "
 			    "to DIF device\n");
-	ret = check_device_access_params(scp, lba, num, false);
-	if (ret)
-		return ret;
 	dnum = 2 * num;
 	arr = kcalloc(lb_size, dnum, GFP_ATOMIC);
 	if (NULL == arr) {
@@ -5779,6 +5776,9 @@ static int resp_comp_write(struct scsi_cmnd *scp,
 			    dnum * lb_size, ret);
 
 	sdeb_meta_write_lock(sip);
+	retval = check_device_access_params(scp, lba, num, true);
+	if (retval)
+		goto cleanup_meta_unlock;
 	sdeb_data_write_lock(sip);
 	if (!comp_write_worker(sip, lba, num, arr, false)) {
 		mk_sense_buffer(scp, MISCOMPARE,
@@ -5791,8 +5791,11 @@ static int resp_comp_write(struct scsi_cmnd *scp,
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
2.56.1.987.g2ec0ab4260-goog

