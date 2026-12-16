Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797403519;
	b=gUg96kZPup4tgglDty0g/5IW5uaVpD/kzTu9Z+IFBDY2Z9L91euzakRM+6Dy/emu0cdG
	 xo1y6i7zvOzahxjhLYQyp1ZsgsUU69o5jCduLrBze5XlXXYN5IxZXLCIastnrA6oUMlQC
	 S+6BA+BERTZOAWVAIBi8LHS491FPcNnnrl7KwNgP6bUBFEtxUibZxcqAvZVfHr7iBIXCm
	 S3xZkQqv32A/9agZWxz8CD6IZHcoL/54ahO7QZvlw/VzyJRVbEZFkPTfTlh+Rzc4aIc/b
	 OmYzxmTjsqmUCbafGr9heV39XuAZXdp+CjG3wFJaeqcdpd+yRIaDhUwOBJsFrNJhgGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403519;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=bP8uVFL6MmXYIJ6GWAmvH/+yEiO7UznhYRUojIy0iZQ=;
	b=xoY8q167mR8A2wW2DVpWXWZfkh2ldWLCqzqI1yMQa0podfCYT0qGRJaBSxjsYDIURbqm
	 Y1WYNpHQ61gA835p+Oc9BDpngFaGh4nI2MLLuModE2tC+X956/H3Lj3jIgpEAsuH1CKPQ
	 oogqLjb2K5OGnB0fiyCjIvN1DOKmUlQUo07eo6NpbqTItVr3YnjDzM/aBe6FFDORh/tgi
	 hDltohMnKAWRY4HdMWO+ImGi39cFB+lJskKzYGZuUBgv+m79+B7CJxmkBZMczxpaWZXsD
	 1dcDWmNXMjs1xwbclaxVqpaZLotvTR4LfKJ+7zVGroQf5HA4KCq4imnIbWNaarBsrmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f99PLHba;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C9E3606A326;
	Wed, 16 Dec 2026 06:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f99PLHba
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797403519;
	b=XtO2x4IBLBLXelzAICgmhJJB2tRVSIowEFj3ZAszGqTrfs60AG7rvx2LHb6eJS35XotD
	 N4QY6Da6NdUWB3BheV739/Q8x3T3J6w8o/pidqmAbenrK8pOS8kWlFiuxEpRXWyMxcAtM
	 fuQHU93Y7EtgMIv9pRVQVJA++IX1BNmHfA59rKvBaVseQEHEGUA0/0xMgLWLG2O00bqTf
	 JXUeXVTybSRrzdkKKCDF5OgRfYedYOZAfQI3s5AVngaqCJXgEqBacbV0B2K5JApPeSZ+o
	 Gf81tAYl8ywEtdsWwGaCDONvqLttc+2WTLN5xGOSrcJf7RsblWyT0z3E5Xlp8RVqceg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797403519;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=bP8uVFL6MmXYIJ6GWAmvH/+yEiO7UznhYRUojIy0iZQ=;
	b=Rl3AJ6xsHZYRmJgRCxsPoLy65wGZc05C8QwAN2ya2x+P6GhbKDquhHOBOa6kErfibuPQ
	 3hqlhW+hjQ1onl2LVyReKAoergP9CVqxteL3av6rOxxnubN1ReV11+sELFXahsNgAiuoB
	 VuWc1UYYyb1RO0y0A72E6m+q3JzWTJFAglDUvb4LSWDbSNJgA++6y+lnJr4SlippBa0CM
	 uqE8dTBwsNjTZM0JEhURuLhY52glzkJ1ZeOJfolzaBfNp2AMLkbPPB/4s+PAyFWzcI3lq
	 WHQ5/wv0rfJ7+nt+hQ6eUSXZA6PR25dYZbZjC5DUdMnB2aDQoH1krqmTBzrgSqz7UAg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 414C81F01567;
	Wed, 16 Dec 2026 06:45:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797403519;
	bh=bP8uVFL6MmXYIJ6GWAmvH/+yEiO7UznhYRUojIy0iZQ=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=f99PLHbalg50iiZIc11rp1+3HFpoHq3pbjNshmodaRPa43oN6Z24DsjIamCoRXWkL
	 4kZbn7+23lHAuOybmWtuURIy5nlSAlSgNkNPhqY4Q+7oRkCNv8p5vzosUMGmp1v47N
	 Te/mUXRJnitc993ZGWCplOThLXsjENvWFEe1iZ1GK+Bmnnu+7hrLTjrdmQxCi/J4J1
	 S2Ps2HoDycC+CUDz0yzKQcFDCODPz/BJz7eASqjF0iPWPV6pIyROIzzFJ+f7YjxCAt
	 FfCw1/lKl/aVWdneDtXgJhBqYS07B7t+OdEDy2hCjgFawNf0KXDJvrMNMQbZP6mARy
	 jXR3ZjRZPOneg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9584A5452D;
	Wed, 16 Dec 2026 06:45:17 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>
Cc: Douglas Gilbert <dgilbert@interlog.com>, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] scsi: scsi_debug: Fix UAF in target fail_reset debugfs
Date: Wed, 16 Dec 2026 14:45:15 +0800
Message-ID: <20261216064515.380-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797403515; l=4300;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=i4G2vMh5E2AFozzBcIm/46a/6OkuoglKwN76nCoTG0g=;
 b=n06Fr3UtIcJkVZ+dIztKx73VCmZ/B+UP5jwmYdn6p2s+ReaGROzcOeXs+EAl7fBkaLNdGpm9E
 HGieguPloB3AMBgD+fYvrOhjTBWgr3pr4wXSyLrvRrfVO/PdrbVKGxi
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

sdebug_target_alloc() creates the per-target debugfs file "fail_reset"
with starget stored in inode->i_private, and both
sdebug_target_reset_fail_show() and sdebug_target_reset_fail_write()
dereference starget->hostdata to locate targetip.

When a SCSI target is torn down, scsi_target_destroy() calls
sdebug_target_destroy() under shost->host_lock.  Because debugfs_remove()
may sleep, sdebug_target_destroy() schedules sdebug_tartget_cleanup_async()
on sdebug_async_domain and returns immediately.  scsi_target_destroy() then
releases host_lock and calls put_device(&starget->dev), freeing starget in
scsi_target_dev_release() before sdebug_tartget_cleanup_async() removes the
debugfs entry.

Concurrent reads or writes on
/sys/kernel/debug/scsi_debug/target*/fail_reset in that window pass
debugfs_file_get() and dereference the freed starget:

  BUG: KASAN: slab-use-after-free in sdebug_target_reset_fail_write+0xb1/0xd0
  Read of size 8 at addr ffff88800f073508 by task scsi_debug_uaf_/95
   sdebug_target_reset_fail_write+0xb1/0xd0
   full_proxy_write+0x107/0x170
   vfs_write+0x212/0x1040
  Allocated by task 94:
   scsi_alloc_target+0x110/0xa40
  Freed by task 94:
   scsi_target_dev_release+0x31/0x50
   scsi_forget_host+0x3d/0x170
   scsi_remove_host+0xcc/0x2a0

Pass targetip directly as inode->i_private instead of starget, and use
READ_ONCE()/WRITE_ONCE() for targetip->reset_fail.  Because
sdebug_tartget_cleanup_async() removes targetip->debugfs_entry via
debugfs_remove() before kfree(targetip), debugfs waits for all active
fail_reset readers and writers to finish before targetip is freed, and
the debugfs handlers no longer dereference starget.

Fixes: f084fe52c640 ("scsi: scsi_debug: Add debugfs interface to fail target reset")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/scsi/scsi_debug.c | 30 +++++++++++++-----------------
 1 file changed, 13 insertions(+), 17 deletions(-)

diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
index c5c4312..1a65cee 100644
--- a/drivers/scsi/scsi_debug.c
+++ b/drivers/scsi/scsi_debug.c
@@ -1257,12 +1257,9 @@ static const struct file_operations sdebug_corrupt_fops = {
 
 static int sdebug_target_reset_fail_show(struct seq_file *m, void *p)
 {
-	struct scsi_target *starget = (struct scsi_target *)m->private;
-	struct sdebug_target_info *targetip =
-		(struct sdebug_target_info *)starget->hostdata;
+	struct sdebug_target_info *targetip = m->private;
 
-	if (targetip)
-		seq_printf(m, "%c\n", targetip->reset_fail ? 'Y' : 'N');
+	seq_printf(m, "%c\n", READ_ONCE(targetip->reset_fail) ? 'Y' : 'N');
 
 	return 0;
 }
@@ -1275,17 +1272,16 @@ static int sdebug_target_reset_fail_open(struct inode *inode, struct file *file)
 static ssize_t sdebug_target_reset_fail_write(struct file *file,
 		const char __user *ubuf, size_t count, loff_t *ppos)
 {
+	struct sdebug_target_info *targetip = file->f_inode->i_private;
+	bool val;
 	int ret;
-	struct scsi_target *starget =
-		(struct scsi_target *)file->f_inode->i_private;
-	struct sdebug_target_info *targetip =
-		(struct sdebug_target_info *)starget->hostdata;
 
-	if (targetip) {
-		ret = kstrtobool_from_user(ubuf, count, &targetip->reset_fail);
-		return ret < 0 ? ret : count;
-	}
-	return -ENODEV;
+	ret = kstrtobool_from_user(ubuf, count, &val);
+	if (ret < 0)
+		return ret;
+
+	WRITE_ONCE(targetip->reset_fail, val);
+	return count;
 }
 
 static const struct file_operations sdebug_target_reset_fail_fops = {
@@ -1308,8 +1304,8 @@ static int sdebug_target_alloc(struct scsi_target *starget)
 	targetip->debugfs_entry = debugfs_create_dir(dev_name(&starget->dev),
 				sdebug_debugfs_root);
 
-	debugfs_create_file("fail_reset", 0600, targetip->debugfs_entry, starget,
-				&sdebug_target_reset_fail_fops);
+	debugfs_create_file("fail_reset", 0600, targetip->debugfs_entry,
+			    targetip, &sdebug_target_reset_fail_fops);
 
 	starget->hostdata = targetip;
 
@@ -7295,7 +7291,7 @@ static int sdebug_fail_target_reset(struct scsi_cmnd *cmnd)
 		(struct sdebug_target_info *)starget->hostdata;
 
 	if (targetip)
-		return targetip->reset_fail;
+		return READ_ONCE(targetip->reset_fail);
 
 	return 0;
 }
-- 
2.43.0



