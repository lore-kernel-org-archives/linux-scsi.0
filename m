Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797478671;
	b=e4RpeC7FhB6vM67HqG9lcIXI6T5cVoUyodJP0ThNNAUJLyw2La6Xn5xAnrzdt3VB1ZB0
	 moXIfym3wDKq5s6WUaK3sCAe9y3Wvv47Ceg22W60r4RfT2/sMMahn5XfNkNf0BmkrrAN2
	 1+FQl/JTL3girGauOpaJSS1w5ffaL1a2gMkgVlUmM9eVbuhOCynlaV7AnEjSUMLiPm8rP
	 pfijhXANoTthrjRh0MeGXzilGu7CaK829H4YbaVH57GRPDZRx8uXUBwIB2kPdcjoUjzNT
	 173WDukVUAbd8OWDDvQdz1aSAK9LTyfz5qkrGiVR27g/lhIWesq+4H69kvD8/OG6WQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478671;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=/XfxKI39l7JIl0e0P1I1p2bsqMqi+802SVWxTeesIWo=;
	b=L3RA6OiTNK2XC+IOIoin2v+yKWLRlGQg/oWL8FscDxzRFWlEPbfwAGpB3bOsLBSe7g+v
	 zu9bTILY9J8qvmYWfuec9luiNFvCTAY5iv44rK37rnsqnVPhbRMKhcEpC/6n7xe7JuUxk
	 Ek32vV5OGllKKRaBN7eAlWwIPwd57BfAov0tC62wU6Rq0yjKfT0YoAR8m7ffQHcMYGQHc
	 ExYaBDhH2dzXFgQqNheARiXgYu8CSrBCx3FLCl0nc0glcF42lF4lrTBDobM6a7UgR+ewD
	 K+jDzEOIoauRAm5YFSMNS4Dgbk0MVFvrgitWo2XzCfi9t/uEA4YUbfrFILn6K+cWjxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POAlpnJW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB3D606A32E;
	Thu, 17 Dec 2026 03:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POAlpnJW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797478671;
	b=LvOVvXJb7+NJIAepUpILOKC8tBNzXKrIAsKXhYRXdf+3cZ1Zh4r33avYxlUam8Bn6h8g
	 rQSSsDJsDf8IFb+T8h/r3VOQj/umUMdxfT0qPhrCPQcS2H+T4TR/KT2R8VFOc/6Tjdp4+
	 +knfygBcNGc2kTH9qv7hEnmCvHRgKqLaJdiz9GiGMT+HbRjJ3ss/6Cbvhsbn7tWM6CO44
	 UpDlFVAH2jw36sOscDxa1ndCJgWExisdotxoffmo6P2A0ssupHMEx9JUPMxyd+fpf8qLF
	 c3N+IsGzFcrj1GDg1YGdLKIGj0z7IpIBbAPz+sgSOF4LzXewccbs0xG5Yp/Ldnc57NQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797478671;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=/XfxKI39l7JIl0e0P1I1p2bsqMqi+802SVWxTeesIWo=;
	b=BmbbjLVJAzQ86dinjVGIErRSdJfVXjqPo1V6RXh/LokXO2u/4es9gNjX3EUo6q1dVo/M
	 vBqRg32Ow8Glpsr+uxqm459YrQJYr+mN+NLruhu5VgepsXvbLov9sTvnLMRPML8EWc/FO
	 JYEdfSFI9tGQO+cNITtvVsmbSKEbNkzZ0l4ecTxRf8m6HjbrnTpaaldmpEVl8xNG2TlRw
	 meB3apC4UXFYr5f18Qh2/dcBysAXaAgpj3D5zFt7rDWmFwDvDhPETGtO+yPwfnVA4yJsf
	 CCtfijmuL2GM2/lQTCSUUp6vV6/9uUylmO1DjSejpjq4wk78Xny1duoLXGRuV6inx/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9A5F11F01568;
	Thu, 17 Dec 2026 03:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797478671;
	bh=/XfxKI39l7JIl0e0P1I1p2bsqMqi+802SVWxTeesIWo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=POAlpnJWCxTplx4P53+kWvdIxGC2+tyEdkdMifwrsQSOIKBeHpHLJG3g/WgVwkND6
	 OxTPiNd5a853x9KyT9YkhI6EHeghwfkIL8GwFBUuGM4De3ghCMYG7dZfMoU2fZ/ibQ
	 AcZ3ZlwHqpQU6NmnZiPnt0AK9hM3TRJfBB0xMj4htScjLDmgSTCLY/q0bu+uL24tdm
	 hx80fw3OgEn1h6ahALimn8QLwMAT2A08BpGBb+xAqCFhbpBO+XJqdFvt6wggdDWflP
	 KOiiTtbzBewuI3Ld/yM1Pz4D/NNxUCRxKQkQrJniQr6HVxZ7zvZJKqV4/X4CMZYjtZ
	 kk//TZeauqE5w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2768754A0C;
	Thu, 17 Dec 2026 03:37:50 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>
Cc: Bart Van Assche <bvanassche@acm.org>, 
 Douglas Gilbert <dgilbert@interlog.com>, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 1/2] scsi: scsi_debug: Fix UAF in target fail_reset
 debugfs
Date: Thu, 17 Dec 2026 11:37:48 +0800
Message-ID: <20261217033747.496-2-luob87709@gmail.com>
In-Reply-To: <20261217033747.496-1-luob87709@gmail.com>
References: <20261217033747.496-1-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797478667; l=3893;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=HhUVsH0mp/GnRMvSW0FaWMLqDnS/QV6Hl1m1HM676J0=;
 b=c4Y9yUC9ZvSqqa5aVrw9UDck2pSJ4Teq00Jg6EiLK5uHkNDBIu11LVf9qGtXwMIeKGU9DhLwq
 6hBRtRPLdFsBfEVoo97LDmF51mcSMFn9U64VHL52LiCK5Hc4IqXxbYn
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

sdebug_target_alloc() stores the struct scsi_target pointer in the
fail_reset debugfs file's inode->i_private.  When a target is torn down,
sdebug_target_destroy() runs under shost->host_lock and therefore defers
debugfs_remove(targetip->debugfs_entry) and kfree(targetip) to an
asynchronous work item (sdebug_tartget_cleanup_async()).  However,
scsi_target_destroy() frees struct scsi_target as soon as
sdebug_target_destroy() returns, while fail_reset is still visible and
can be concurrently opened, read, or written.

A concurrent read or write to fail_reset then dereferences the freed
starget->hostdata pointer, triggering a slab-use-after-free:

  BUG: KASAN: slab-use-after-free in sdebug_target_reset_fail_write+0xb1/0xd0
  Read of size 8 at addr ...
  Allocated by task ...:
   scsi_alloc_target+0x120/0x9d0
  Freed by task ...:
   scsi_target_dev_release+0x60/0x70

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



