Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598317;
	b=3n/vy3kvAMKkWDNnckW2v24hAg/flzDmFwN5n3HOgm1AHmFs8iy9rbTDE1qFWOKu+LBG
	 8QC1MjKJoOkQNBLoI7EEDELbbMjj+R749OLeL9dyULi/+T4gEgQJRQGzkKtSLxhmYbYF7
	 n2DDPYeSo/RKUY8jGXskxxSy7dNVfOlwem0D7HTRLh1b5QPHM9RLJpSzqibXFILeKMPHY
	 0Q7JalMpgtJAIFEMzbuKOMJ6XVvd4HGH1PH5sf0j466MtTXwe76eJQxDmBwGsPpLcCwD+
	 3apPwfOyiitCb3PpS6JeLi5RkGGdOjcCm0NhvxUMzs94gdGLSc5PHLht33JW612K+vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=82/VDDS/cWPKtDO1D5QW3xYHmXG+FTXRtUfFN5pQ4sw=;
	b=ood7pDJ5kcK3Rxcgp7fvUGztlzXpgI6KYDckaU+G6WxXiQ5T2QD3cyT/QavVxbdH/LJw
	 kCEHmtCm0mpi3Gdp6qzJWkIL2OGhbj7rhEKsYIIJDXeKZR61joB/n/52yLi8W1dsgG3px
	 xpdZf1/Bpyag9ha12E/MPWF1lmeD6NLwXUrADjtGHDvxDKTDLoM0ENBsKLQglAGJXX4+Z
	 61yguhHdchikEJ/jLxSP4+mYVvJFnKO6R7UNL4uuuRgPlIaIzmGeQIvtvzBJavMlAnLNq
	 odbC+XWMiXwDghZFlGvaBbjMQIUhLn2qpeUz3M9Hz2S9nKHUEoiJKmVJ1L5ZNTH0/TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCseVHPD;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB51F606A69A
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 12:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB51F606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCseVHPD
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso1338041b3a.0
        for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 04:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797598315; x=1798203115; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=82/VDDS/cWPKtDO1D5QW3xYHmXG+FTXRtUfFN5pQ4sw=;
        b=pCseVHPDcMuZIrbysqqlZHeHacinm2XTLw99l+r1r443U8lW26TAsZu9sdE8K+6a6u
         mwcE8O5VrgeMjr0PqM2SRp/fMQ8rTSKqDw7K0Oc4FvGOdwp5nIt4/7sr0eSV49nX2iSA
         HxlwbAJEHzJ10p8pHvBvUOGiZNrGunts9JwhA3SGXm8mUGxMOjcxRoRmqd8l4xwLk9Ts
         OTBX3vFADdEbix2z0lgTtCb36P0WlCUnpjZxJ/0kLyOJzjDSHVzGNBeVWowUcirroVgJ
         kwyHLd0r7R+9rbJC5ex2GrYS4Zi/ivlp9QjekCZna3uL19Xks3AWcmMc7P9iHeqx50Bg
         8dNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598315; x=1798203115;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=82/VDDS/cWPKtDO1D5QW3xYHmXG+FTXRtUfFN5pQ4sw=;
        b=zXyWFIUsIbyL/H30MA9UvsVcooTg0OLI6JJ+Ecjpbus1gDfupX/YyY0OayDUX7faaV
         +bUJoSHUfTj1yMhkpGXemjqtA5ww8NLO99/6zbRa+lquWxPXbpngCL4QJOywZu28OcGh
         EdOcsluOOjwvtP0c2NV4Ao14JyDprcYLOtSwELBjXFbG9Ax9IJzopHra3BWDmfwyvwJ6
         AWgDqidOBuYa7nFQL33CaF2MTwStqCqy71iExozUY4GaDjK/cGvifc5T45mI7CXfs6qe
         DcleI6Z1YbLlJhNDRt2eCuE8Nu3vs1Atrtw/97NoVk+Sdx16OXFGydB3HRdPMTP8CuRm
         rUJg==
X-Gm-Message-State: AB4q+uHi3CayzPgDa+OcvPxUFCvzOUag7xvW38JDJSCRmDaxyv9WemBD
	784COSIg1OGi1JvHpNUPeraTmM9vjwQBnmQ02N9Q4SRd8X0qHmLYPL/y
X-Gm-Gg: AZFdTZeYujRfAKuurm5sw5OFfBqFspqnJeIWxXXI47edEoQace6cy8E9MSb36wqEkv6
	N7nM04Os65L4phtj4DC7vWjn93FPtuAAvsZVlA50Q2KE1ZNyDb0ksaTpHC/sRCtjVEZbg615zlj
	zadZLtbGuH5teHcMEmpo3dExLZ0rHxAixqE/9L71yqnLKEZ75yipBiq+GPyJBJF3u8427WncHjh
	5JSAYv7ZoSK7ribgENtYCGpgHj+kydgVIfNSItlXJ5pyey/v5zuOXZfvw+Slwhcm6Lez0orhiJx
	LRdctqGrKby1Zf6mW0roxcRC1QGUCG88H54xX8+mNcYgpOijPVT9TqYc8XZVRIOBMquj1K9p/YA
	QmjFsNrnV490vdVuEtwew7nN2cNtbjBIYQBIfZcExuW7G6MYgwfOfvnTARqdQfJAooYSwkzS61q
	PL9lAzQLXIKP0T6/3zyZ4DJEkr0JFtnarPBrAstQLzQqBuw/E8cBLo0sVohsnLMGtTmljEI2S4m
	Makrh4skK/jPNB3kh/+uOV8G3TWyHHoV+6bMa0kWs3C/1ZiApHb9nept2EiHSYdYVZeQk9XZude
	+onzookCayxaRoVUWfK3QM/VdvKggtK4PjOgQ85jSjWCnAwglpuh33LhhM6nZaUYt2jN9U98amE
	3Wm/0puprNhfUCkxr+v184N4K4qkphjf6j41m6cv/y6aGLeJ/N9IsCk57dINpBTV0f9ht7GhdFn
	rZ2cULULWhajxCGGxb/WN/ERsRUK7ZjHgJMM4w2arJmgmNZwbKWUDgn0mfNgdzyBaNcY8x2iKV5
	oz5cFup7aPdhw==
X-Received: by 2002:a17:90a:c10e:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b96ffee5c6mr4138719a91.49.1797598315146;
        Fri, 18 Dec 2026 04:51:55 -0800 (PST)
Received: from end ([113.199.229.162])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b950d5bc7csm15901279a91.10.2026.12.18.04.51.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:51:54 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH] scsi: target: core: Don't clear lun_access_ro before the RCU grace period
Date: Fri, 18 Dec 2026 23:51:47 +1100
Message-ID: <20261218125147.16848-1-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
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

core_disable_device_list_for_node() unlinks a se_dev_entry with
hlist_del_rcu() and frees it with call_rcu(), but clears its
lun_access_ro in between. A command that looked the entry up under
rcu_read_lock() just before the unlink can then read lun_access_ro as
false. The LUN's lun_ref stays live while a MappedLUN ACL is removed,
so transport_lookup_cmd_lun() lets the command through as a write to a
LUN the initiator was mapped read-only. Nothing reads the entry after
the grace period, so clearing the field has no other effect.

Stop clearing it. Also mark the lun_access_ro accesses made without
nacl->lun_entry_mutex with READ_ONCE() and WRITE_ONCE(): the RCU readers,
and core_update_device_list_access(), which changes write_protect on a
live entry.

The window needs the MappedLUN to be removed while the initiator's
write is being looked up, so it is narrow. It was pointed out by the
Sashiko AI review of the XCOPY write protection patch, which adds
another such reader in target_xcopy_locate_se_dev_e4(); that one should
use READ_ONCE() as well once both are applied. Claude, an AI coding
assistant, helped write this patch and changelog.

Fixes: 29a05deebf6c ("target: Convert se_node_acl->device_list[] to RCU hlist")
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
Sashiko's review of the XCOPY write protection patch flagged this race for
the reader that patch adds:
https://sashiko.dev/#/patchset/20261218120334.45074-1-sujaltuladhar1231@gmail.com?part=3
The same race applies to transport_lookup_cmd_lun() for every WRITE, so
this fixes it in the core rather than in that patch. It applies on its own.

Tested on 7.4-rc7 in a VM: write_protect changes through configfs on a
logged-in session take effect at once in both directions, and a MappedLUN
that is removed and re-added with write_protect=1 rejects writes again.
No KASAN reports (KASAN kernel).

 drivers/target/target_core_device.c          | 11 +++++++----
 drivers/target/target_core_fabric_configfs.c |  4 ++--
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/target/target_core_device.c b/drivers/target/target_core_device.c
index c5d5d6a91fee..d87e0f446127 100644
--- a/drivers/target/target_core_device.c
+++ b/drivers/target/target_core_device.c
@@ -65,7 +65,7 @@ transport_lookup_cmd_lun(struct se_cmd *se_cmd)
 				     se_cmd->data_length);
 
 		if ((se_cmd->data_direction == DMA_TO_DEVICE) &&
-		    deve->lun_access_ro) {
+		    READ_ONCE(deve->lun_access_ro)) {
 			pr_err("TARGET_CORE[%s]: Detected WRITE_PROTECTED LUN"
 				" Access for 0x%08llx\n",
 				se_cmd->se_tfo->fabric_name,
@@ -188,7 +188,7 @@ bool target_lun_is_rdonly(struct se_cmd *cmd)
 
 	rcu_read_lock();
 	deve = target_nacl_find_deve(se_sess->se_node_acl, cmd->orig_fe_lun);
-	ret = deve && deve->lun_access_ro;
+	ret = deve && READ_ONCE(deve->lun_access_ro);
 	rcu_read_unlock();
 
 	return ret;
@@ -252,7 +252,7 @@ void core_update_device_list_access(
 	mutex_lock(&nacl->lun_entry_mutex);
 	deve = target_nacl_find_deve(nacl, mapped_lun);
 	if (deve)
-		deve->lun_access_ro = lun_access_ro;
+		WRITE_ONCE(deve->lun_access_ro, lun_access_ro);
 	mutex_unlock(&nacl->lun_entry_mutex);
 }
 
@@ -466,7 +466,10 @@ void core_disable_device_list_for_node(
 
 	hlist_del_rcu(&orig->link);
 	clear_bit(DEF_PR_REG_ACTIVE, &orig->deve_flags);
-	orig->lun_access_ro = false;
+	/*
+	 * Leave lun_access_ro alone: RCU readers can still find orig until the
+	 * grace period ends, and must keep honouring its write protection.
+	 */
 	orig->creation_time = 0;
 	orig->attach_count--;
 	/*
diff --git a/drivers/target/target_core_fabric_configfs.c b/drivers/target/target_core_fabric_configfs.c
index ab8f81650710..3c563061b400 100644
--- a/drivers/target/target_core_fabric_configfs.c
+++ b/drivers/target/target_core_fabric_configfs.c
@@ -124,7 +124,7 @@ static int target_fabric_mappedlun_link(
 	rcu_read_lock();
 	deve = target_nacl_find_deve(lacl->se_lun_nacl, lacl->mapped_lun);
 	if (deve)
-		lun_access_ro = deve->lun_access_ro;
+		lun_access_ro = READ_ONCE(deve->lun_access_ro);
 	else
 		lun_access_ro =
 			(se_tpg->se_tpg_tfo->tpg_check_prod_mode_write_protect(
@@ -168,7 +168,7 @@ static ssize_t target_fabric_mappedlun_write_protect_show(
 	rcu_read_lock();
 	deve = target_nacl_find_deve(se_nacl, lacl->mapped_lun);
 	if (deve) {
-		len = sprintf(page, "%d\n", deve->lun_access_ro);
+		len = sprintf(page, "%d\n", READ_ONCE(deve->lun_access_ro));
 	}
 	rcu_read_unlock();
 
-- 
2.54.0 (Apple Git-157)

