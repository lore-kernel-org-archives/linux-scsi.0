Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079317;
	b=o11HshjkHpj0rDNJqi0+iisrqOsquR4lixX02AZte03i6hbiaw9EsG01hGElJOsb4XFf
	 59pLgMETfZYUsHoj1hA0tN2ndyj47hwC0HaXlAfBB8JJo0upqT7QqgVInF4hNKOk6hlSW
	 +TiXQGa5MqYUDPBE4qMt0mGOUpIHFsjK2ju+RVGwGr2HBOHHjvYwAjCZeAT24W8F+qFc7
	 boW4V+5VQ3lA93fOuP+93LDaDvSu2YPxtOeu+oOV0N7YhbKwPS6ijTZMkqFs5vBGUwMei
	 foHy9UOUtKALDXXQV8abSn4EHK302eRiHTtw/KlGbFtvvYF2CC0QyRDsUExyKQUuVbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W6ByZw+xCRrhVpnQvtMgTGjsvmo7sZ5a4TvaQDC910U=;
	b=3Waf6AjZzZMqIGDUSJyorzqhxaYIEQvQ4cksAGNyS/S6psk/6sFNDgXabcFrVq9zIFbM
	 W/ZeHI4hr2GmuQGfdFDc6EgtE1CmZuUvAQPisILr+cf9Lmx0tZpDa5WSQ5zvASiU9zUDw
	 hDAHvoGTKB0OenhdHQr5asKQlaIFcC1qdkzoGTjgPDzrXK3gKsaFDacpXHnZAIkPhjK7k
	 LjpbBrVGs5Q4InJgub1zvig2XXJ3PRzMJauMTIIh+47QxtrethZGUhL2Wt+DxbaPig5hp
	 HrfaGCehbgTck+TflviLx3TvQFqHPE+r6pbhJaqnYjL2QflYE7XBxPF04kxz2BmRU+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4IgYMUZ;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFFB8606A31D
	for <linux-scsi@vger.kernel.org>; Sat, 12 Dec 2026 12:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFFB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4IgYMUZ
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f05b465cd1so11004015ad.3
        for <linux-scsi@vger.kernel.org>; Sat, 12 Dec 2026 04:41:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079316; x=1797684116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W6ByZw+xCRrhVpnQvtMgTGjsvmo7sZ5a4TvaQDC910U=;
        b=r4IgYMUZ9z3xWHWU+O95fu6hRww6+XFl5dQ9t/XvDXy4rXvpR6f0IgpjTk2JdSSJGL
         JLsad5a/G5fCXkJ2isbYc3CEfg9LS+CAs9K3ksfAdIk48XDm5K1nFqPoV0Vm8hkJZP4c
         5gDzYKL7HkpSto2OmB0IZ17MwpoCXNQV36ZC4boLIX8b1XJQbV85oLeo2WGqSDgcFg6Z
         QFsv+vQNEJWIf2J+ZRZmUKxFnGXADIyQ3BTqFrkZUsqMX1TmvCAEeK+eJSinG3PP1wBZ
         9OgcW/BgKXMscjBD4tXcjl5bdTm6KMvm1tzUDoLCriV3ygFG+HeGwvKJ5HVQbVXDcy9T
         IG1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079316; x=1797684116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W6ByZw+xCRrhVpnQvtMgTGjsvmo7sZ5a4TvaQDC910U=;
        b=l05zJERrdwb+KxtR+9lCtVpja2Sxe4nCPB1p+pWLzZkBmIaUlxduahg65nnzvm5D00
         hvNsxPGtkEEmXG8va/qK5ka9U3H0gAyh4byjRb0YwAmZ4fkYGG6efUOugFkTySxUiI+C
         es7E6ZliSBe0se1CSLMRhNVaUfKBZ8x1jeIuc+7ADhcx5F947Y18XbheSOamMJLHUw21
         coKQcCcrgrNNUIzzSUlhXwKZdW0PfIrQ6sY70uoIH3dN5iZ9bo5+yZNKSxtDvEvH2b31
         LLeMp1ifgdJyhpoQ7d1w/YTaN6ffoLTadGG6oldQ6AXSKoL3EcFzBS2jRl3xnAZxJKEP
         NRZQ==
X-Gm-Message-State: AB4q+uF0eiAVrr2M2kgev3JhcYhVlabLFafEh4H32DWOC3omvjzDaMsW
	jVreWl31JsblKVSyx2iVuPwa0yVYdWJu4uqhRwfontqTVKCjicrDcpfG
X-Gm-Gg: AZFdTZcdadFS8ChDXJTokcblRXuT1udPFtcOgdWsvsAtmlQDwL9ytJVPZkrJKcCA9s3
	4yFWMxJhSQK8YDIEe2v+05XWOYR+tD1eQZVBrkSNV/0aEwZdel4FUmSdySQkJpNDVuA9LQuMdlP
	zGxc1m+U4Os+O1AjDEv+R6IvzCnrgV+hOwHByW3Q0O4LxaPSHl2oaSTnjZKIyUN4s3K8MWbaF6X
	udya4wVLWDDZTh6ADj9AUCZZReJfSKJq6px4SxtiMAfcSfzl8QA903zY95XpL7i9erkJAMWJIp7
	t1NUKP5Xm+0IKd1skdHoRcOh9EKoWBAk+jrTSj/vF6p37UC3CE9y/7HiO8GcSYcU85ajsa3HbcF
	iYdtWrMriVoQuLABBYk/htUHtwPJbnX/MpcZG81lYP7uzqgTVZoq3Nl4ue02hJ1C7HlSPpWzyhh
	/FmSRkVyy2jRydGgsWHlxGY+6Djf42SrPKVZTX8sOhWm85arx4LjF4fkITiMGwapNNEAnR1mhTd
	5W3pg+L1/xV65KCd9fBS7GnZ+6YhsfrAuvflrD/z7fzG109ggBGjYvBrtV2iNVv3hg6m5uRyDod
	HPYMhajKA4rtvtUmNCaNMEcUuTtk
X-Received: by 2002:a17:902:ef50:b0:2ed:2475:e413 with SMTP id d9443c01a7336-2f49f589469mr11136005ad.74.1797079315224;
        Sat, 12 Dec 2026 04:41:55 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b70e18sm2471935ad.44.2026.12.12.04.41.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:41:54 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] scsi: target: sbc: reject protected WRITE SAME before DIF processing
Date: Sat, 12 Dec 2026 12:41:32 +0000
Message-ID: <20261212124132.16230-1-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212103153.13627-1-physicalmtea@gmail.com>
References: <20261212103153.13627-1-physicalmtea@gmail.com>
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

WRITE SAME carries one logical block, but sbc_setup_write_same() passes
the destination block count to sbc_check_prot(). With WRPROTECT set,
this can inflate cmd->data_length beyond the supplied data SGL. A
protected WRITE SAME spanning multiple blocks produces this report
before the backend is reached:

  BUG: KASAN: use-after-free in crc_t10dif_update+0x91/0xf0
  Read of size 1

  Call Trace:
   crc_t10dif_update+0x91/0xf0
   sbc_dif_verify+0x549/0x790 [target_core_mod]
   target_execute_cmd+0x16f/0x580 [target_core_mod]
   vhost_scsi_write_pending+0xe/0x20 [vhost_scsi]
   transport_generic_new_cmd+0x2d5/0x690 [target_core_mod]
   __target_submit+0x93/0x190 [target_core_mod]
   target_queued_submit_work+0x56/0x160 [target_core_mod]

The fileio and iblock backends already reject non-normal protection
operations for WRITE SAME. Reject them in sbc_setup_write_same(), before
protection SGL allocation or DIF processing, using the same sense reason.
Checking prot_op also covers protection insertion with WRPROTECT=0.

Restore the original data length before returning the error, since
iSCSI still uses it to allocate iovecs and drain Immediate Data after
a CDB parse failure.

Fixes: afd73f1b60fc ("target: Perform PROTECT sanity checks for WRITE_SAME")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
Changes in v2:
- Restore the original data length on rejection, as suggested by Sashiko,
  so iSCSI error handling uses the length supplied by the fabric.

 drivers/target/target_core_sbc.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index d50be66d32b9..b25f7de20e06 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -285,6 +285,7 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned char flags,
 	struct se_device *dev = cmd->se_dev;
 	sector_t end_lba = dev->transport->get_blocks(dev) + 1;
 	unsigned int sectors = sbc_get_write_same_sectors(cmd);
+	u32 data_length = cmd->data_length;
 	sense_reason_t ret;
 
 	if ((flags & 0x04) || (flags & 0x02)) {
@@ -342,6 +343,12 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned char flags,
 	if (ret)
 		return ret;
 
+	if (cmd->prot_op) {
+		cmd->data_length = data_length;
+		pr_err_ratelimited("WRITE_SAME: Protection information not supported\n");
+		return TCM_LOGICAL_UNIT_COMMUNICATION_FAILURE;
+	}
+
 	cmd->execute_cmd = ops->execute_write_same;
 	return 0;
 }

base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.53.0
