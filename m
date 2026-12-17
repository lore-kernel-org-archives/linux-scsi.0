Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530607;
	b=siiT3/uQtL5w+4yWfbQgBDHA+PVaRTdpXH1yM3DGPLO7RKjIOTUwX9tfCHe1Kq3HXPIr
	 ExNV9Ptr1xA+8m1AOEbvOBJSJBVQG6l3UGWYY54pUjWhWNr8Lf+1IDhEa3GP0PCMHixYO
	 kBZBMggcDM33Y5IlUBNUux6ySZ0qNeddhqO04z2H4vyhzPDr+JdDgnIwKaNQXMpi8TSoO
	 VZSfNL0Q3KP2XE2Zeeo0wqy9T3Jn1RSCNcMIRj6XLdf8gPb5ewHHBhYNzzDn6lKAtRMi7
	 tcvjos/Rd+NcmfJSFobl/U0EYp1/j5lDnUEsbo7V1ffKr0vazvV5gll3d86zdW/pDlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530607;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WzjzoyV+iHkN+sPQgyp1nE3vj6nEPN8CCyb6DJLcWCU=;
	b=KTCYXnwfU3x7TR0Qhk40jqNhgC3vDgoepHqX1SJHie5j9UupVfPuO19xSgZVZoAeMI5t
	 kSm3KKVfbxYajvZxKY+l2mJEp5eaSLIrjN3XNjK2sxlGHfFEAh/EGMIbaS5KLVCTOvEXw
	 YAcTRNwELp5+vWkup6HMJlNA8qkF/F6v6PdcCmfcHjGSfX/ZOBip2FU7A1mEKYWjAHvvj
	 gTi4Bw/IrV2xiDWdNxKqi2VKY3E4fi+uWFmaksAnyNU5vUISSo5B24QgjA7u/oCB4s5Is
	 ukuz7omAJvgl7powKqByT5SFvg198XDKj7WcTmQRsqkwyhOdgDu8fPAUFhw5TaECh4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKeU3O0n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3BF6606A336;
	Thu, 17 Dec 2026 18:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKeU3O0n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49C671F000DC;
	Thu, 17 Dec 2026 18:03:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530607;
	bh=WzjzoyV+iHkN+sPQgyp1nE3vj6nEPN8CCyb6DJLcWCU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BKeU3O0nfo8QIYC7j0pJTJiC3e7tMlZmGQN9Vwmwh5uqvPkPKQQbe6v9qOOJoEspW
	 xp0pjoMFrCuDOSXgjEH+eDBlCVFSvytNhLk4mTX2OGiUMmpwghfqplq3sH/KlXnrdh
	 GCf5X3/IcSnlvIzkzJEa75grdscSQjwLGJaxb7rZ+rh9asdp3hIdsGgEvKcTe2AL87
	 hlmrPZ3lT6c8A5Pp/7dp36CPaa/yHYwHueOHT8/SPol7gMdRcvH8Xv0/RSUR2WoTz5
	 iArQNWV3vMBOhzDYOR/X6wZGZisjVaorsEQucB9VVKH14LlqUpxDq7lig2pTWeQ4Th
	 ga29g6FxiovLA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Douglas Gilbert <dgilbert@interlog.com>,
	linux-scsi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 01/12] scsi: scsi_debug: Mark COMPARE AND WRITE as a write access
Date: Thu, 17 Dec 2026 18:01:42 +0000
Message-ID: <20261217180314.3449707-2-lee@kernel.org>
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

resp_comp_write() calls check_device_access_params() with write set to
false even though COMPARE AND WRITE modifies the backing store.  As a
result, it bypasses the software write-protect check and skips ZBC
write-access validation and write-pointer updates on zoned devices.

Split the lockless LBA, transfer-length, and write-protect checks into
check_device_access_bounds() so resp_comp_write() validates them as a
write before allocating buffers or taking locks.  Under
sdeb_meta_write_lock(), validate ZBC write constraints without opening
the zone yet, and only implicitly open the zone and advance the write
pointer after comp_write_worker() succeeds so a miscompare leaves zone
state unchanged.

Fixes: 9447b6ce944b ("scsi: scsi_debug: Implement support for write protect")
Closes: https://sashiko.dev/#/bug/linux-0b24b1f8-28c0-4efa-915b-66147893a0f1
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Split lockless bounds and write-protect checks into
   check_device_access_bounds(), validate ZBC write rules under
   sdeb_meta_write_lock() without opening the zone early, and only open
   the zone and advance the write pointer after comp_write_worker()
   succeeds
 - Rebase onto latest linux-next

v1 => v2:
 - Rebase onto scsi/for-next (no functional change)

 drivers/scsi/scsi_debug.c | 47 ++++++++++++++++++++++++++++++---------
 1 file changed, 37 insertions(+), 10 deletions(-)

diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
index 8fe37cc0be4e..3c8852cc2af7 100644
--- a/drivers/scsi/scsi_debug.c
+++ b/drivers/scsi/scsi_debug.c
@@ -3927,7 +3927,8 @@ static void zbc_inc_wp(struct sdebug_dev_info *devip,
 }
 
 static int check_zbc_access_params(struct scsi_cmnd *scp,
-			unsigned long long lba, unsigned int num, bool write)
+			unsigned long long lba, unsigned int num, bool write,
+			bool open_zone)
 {
 	struct scsi_device *sdp = scp->device;
 	struct sdebug_dev_info *devip = (struct sdebug_dev_info *)sdp->hostdata;
@@ -4000,19 +4001,17 @@ static int check_zbc_access_params(struct scsi_cmnd *scp,
 					INSUFFICIENT_ZONE_RESOURCES);
 			return check_condition_result;
 		}
-		zbc_open_zone(devip, zsp, false);
+		if (open_zone)
+			zbc_open_zone(devip, zsp, false);
 	}
 
 	return 0;
 }
 
-static inline int check_device_access_params
-			(struct scsi_cmnd *scp, unsigned long long lba,
-			 unsigned int num, bool write)
+static inline int check_device_access_bounds(struct scsi_cmnd *scp,
+					     unsigned long long lba,
+					     unsigned int num, bool write)
 {
-	struct scsi_device *sdp = scp->device;
-	struct sdebug_dev_info *devip = (struct sdebug_dev_info *)sdp->hostdata;
-
 	if (lba + num > sdebug_capacity) {
 		mk_sense_buffer(scp, ILLEGAL_REQUEST,
 				LOGICAL_BLOCK_ADDRESS_OUT_OF_RANGE);
@@ -4028,8 +4027,23 @@ static inline int check_device_access_params
 		mk_sense_buffer(scp, DATA_PROTECT, LU_SOFTWARE_WRITE_PROTECTED);
 		return check_condition_result;
 	}
+
+	return 0;
+}
+
+static inline int check_device_access_params
+			(struct scsi_cmnd *scp, unsigned long long lba,
+			 unsigned int num, bool write)
+{
+	struct scsi_device *sdp = scp->device;
+	struct sdebug_dev_info *devip = (struct sdebug_dev_info *)sdp->hostdata;
+	int ret;
+
+	ret = check_device_access_bounds(scp, lba, num, write);
+	if (ret)
+		return ret;
 	if (sdebug_dev_is_zoned(devip))
-		return check_zbc_access_params(scp, lba, num, write);
+		return check_zbc_access_params(scp, lba, num, write, true);
 
 	return 0;
 }
@@ -5759,7 +5773,7 @@ static int resp_comp_write(struct scsi_cmnd *scp,
 	    (cmd[1] & 0xe0) == 0)
 		sdev_printk(KERN_ERR, scp->device, "Unprotected WR "
 			    "to DIF device\n");
-	ret = check_device_access_params(scp, lba, num, false);
+	ret = check_device_access_bounds(scp, lba, num, true);
 	if (ret)
 		return ret;
 	dnum = 2 * num;
@@ -5779,6 +5793,11 @@ static int resp_comp_write(struct scsi_cmnd *scp,
 			    dnum * lb_size, ret);
 
 	sdeb_meta_write_lock(sip);
+	if (sdebug_dev_is_zoned(devip)) {
+		retval = check_zbc_access_params(scp, lba, num, true, false);
+		if (retval)
+			goto cleanup_meta_unlock;
+	}
 	sdeb_data_write_lock(sip);
 	if (!comp_write_worker(sip, lba, num, arr, false)) {
 		mk_sense_buffer(scp, MISCOMPARE,
@@ -5791,8 +5810,16 @@ static int resp_comp_write(struct scsi_cmnd *scp,
 	/* Cover sip->map_storep (which map_region() sets) with the meta lock */
 	if (scsi_debug_lbp())
 		map_region(sip, lba, num);
+	if (sdebug_dev_is_zoned(devip)) {
+		struct sdeb_zone_state *zsp = zbc_zone(devip, lba);
+
+		if (zsp->z_cond == ZC1_EMPTY || zsp->z_cond == ZC4_CLOSED)
+			zbc_open_zone(devip, zsp, false);
+		zbc_inc_wp(devip, lba, num);
+	}
 cleanup_unlock:
 	sdeb_data_write_unlock(sip);
+cleanup_meta_unlock:
 	sdeb_meta_write_unlock(sip);
 cleanup_free:
 	kfree(arr);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

