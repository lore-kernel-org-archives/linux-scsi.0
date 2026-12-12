Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079595;
	b=HYOQci0SXk0HlbmrckGLdNXWIMDbERNNpeMD4i8eatGAcvhQJub68qJ1H9Mtx8dFX0lB
	 dpAHYM+8iAaJZ5y/9eYx2wx8m5rg2qlJS+ang3LPGttlvSGQRjp0sXZ+Z1E60WA0PThBj
	 Rf3dbiRUIvQeBlFWmiSbI7LVAdo0bkqOktHk47YAN1ukDjWsxF03pierAekUp70p60z4V
	 5RPoW4pmvfGnIbEmBwZ7g2aGJVdGT/dF/4j3WWJ55UIRnP6XKb4X+/zTPqsvOfqwm2OoO
	 DPM2dHwsoGo21hxK/b5SIsgeH1fVdOb56bJX/zOKE8TsgRQWuf0Omfc8jodLhJevOgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=w0grpE/xrUEN+KJb+owiLwKfK0nJBY3R75UkTq8XN2w=;
	b=jAVCKfLxBcIfoucCvjYZNNTleXveZtV8MjMkwVEy5Xi/1ndSXjc2IlbRz7/iGacVfWpj
	 vup4vxSl/9DCG7h10Otaggru/tG47dGMV5iSE1JV7JENLz1viLbaGa7WPblOUOJCA315K
	 POWOTGaSrAzxCwh/m8GIuoHyx/ZuHdcaL4qTYufaCfwk7kyyAHDrlHsxxGT6BnlDcGFf9
	 myXyTkBYteRw1iNvbKCkj7un5YkEMMCoMvbYJ7BHx+KhmaR2Q4Dv2EvkgXMvwINU6/5r+
	 kDk92poWrPdPDULtQmRB1GG0/fTPMM1hQJpYopJDOkWtiI+9T/T7+4yZogmKx3pLNdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6E4gZ54;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E22606A31A
	for <linux-scsi@vger.kernel.org>; Sat, 12 Dec 2026 12:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3E22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6E4gZ54
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce14634f546so669395a12.2
        for <linux-scsi@vger.kernel.org>; Sat, 12 Dec 2026 04:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079594; x=1797684394; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w0grpE/xrUEN+KJb+owiLwKfK0nJBY3R75UkTq8XN2w=;
        b=u6E4gZ54jYaY/Sk6i8hN3lAHEwWauYlzSHoyrA7FLBHDDSq5hqu0MpMFb5b3NwgZr0
         tlDxUHHw9HS2xESVx+KNcalGRNfsOUoBBrQzhPwMAX91Ds/gI9aNbcmB94mMpnNQMCHv
         YY8B7/UEjTGSrfbF9B+tHnZgRD0AVHv/N1+8n50t00WsWVuR9zdo2GdTpQLjyCfz4mVZ
         CHTPtYKzCGc12khiF8QI6d0tyujh8xXhB9zd0LPUK+LGbs1P9vQpR8NO8GIdD/3Iqq6L
         sGJXC68WshvG6TmGE4+dvwRudag9U2RZDD9bWGNaKIqcL4JM0x27x/DghwKO+zpDNzvT
         pGPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079594; x=1797684394;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w0grpE/xrUEN+KJb+owiLwKfK0nJBY3R75UkTq8XN2w=;
        b=o4v248TGkLlk7JDlRwosRZbW0WbNyfqykB5DVQ92pYMk6RECc/bIOcYhxxY3XI0Pde
         enXhy0HSuQ7t87eZe2+EDZ9m/WiZfdaQwsucm/mnzXLPazIjEFNvEuTWHGGK0ySF5AyH
         LRisoybj8a95UbCIl1/lzmtfjBBHIYPvf58K/24zuhZuLQPWmOJpkqb+VjkTDGXzRwcW
         pkhFUzUOhSW/ON5WuIAQCFQn3bJpHd9i+TrIhkbRcvkYG88aVftDtrrXgPRCsUucJEyr
         FoGBvV6YweTRXNHUce50wli7SBDGJNGkIgx+r6HPbgvIg9Z8G2o79PaUbQJsTNs6mahE
         ZCmg==
X-Gm-Message-State: APuU4Z8utfooI5u9JId6UIh9L7IqsoGYv5b6bysn/+MFMfUrDyJLIt0K
	2xy3H06cyNKA/H3iwrTUG1n+/wxGGNUGRPEuymd5EA/Lg1FhXRavRmdO
X-Gm-Gg: AZFdTZc39MsIlzbV1pdsoZqey69BMyiYhL0UhwxMy7Cycx3pAddMDW2ZkilVLGxoUtn
	FabT9fLq4V+1lvB2zvmdji2P0iwVvqG5bRIRNGwVzL/BXD3WGg7IXCG3CblTGZk1Ot7J427Gfy7
	rUSxhBULA4WTzPUtk2TavpFX3U0+ZR2iQh/byyVIxeU9ZRzV8OMWFJVpFypZSuQq9ZzToscKQ/Y
	xZhPI1mAtBfCdyUSzUCoz6OMezidqsVr6WWDIkvh+rzkJLkLizYInriFFSNgMGqceLhYoxlnNlr
	Q812jNHjpPSe1LQgKYuUCgohrkfBdVoA0z4II0Bwo6bH0E1TISAh9FWNifTJ4Y0p5Oe+qb0D4+f
	jwcvMjGxA4sx0FrY1fceYQN+Jv/YHFPZ9JxASWecaGXdYFW8tICXgPkWgNDtKBwHuNf3wHnhrf0
	XAzK+umysF8mHwMddJ2Rx3UUkjWk/2/9uEnw/OyYwp7rDoEwLr4IoZvclKUKQFKKsctjkbXE+HD
	HHxxaSji1AVaVTJpnuId0F60EzHX7sf4SIGBEvt3Q/WKaOs0jjsQBZd15QqQSX8MBfKlHoSLQab
	UjUkhMV9XPjQHBitD6NNSGP0WyJ+oqadYXKeGgVB
X-Received: by 2002:a05:6a21:e081:b0:41e:20c0:9dad with SMTP id adf61e73a8af0-422f434760amr1099327637.47.1797079593913;
        Sat, 12 Dec 2026 04:46:33 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c871d3sm3440927a12.19.2026.12.12.04.46.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:46:33 -0800 (PST)
Subject: [PATCH] scsi: qla2xxx: Free fcp_prio_cfg in qla2x00_mem_free()
From: Alex Guo <alexguo1023@gmail.com>
To: Nilesh Javali <njavali@marvell.com>,
 GR-QLogic-Storage-Upstream@marvell.com,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 12:46:16 +0000
Message-ID: <179707957684.2597722.7785771577355176070@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

ha->fcp_prio_cfg is allocated with vmalloc() either in
qla24xx_proc_fcp_prio_cfg_cmd() (QLFC_FCP_PRIO_SET_CONFIG) or in
qla24xx_read_fcp_prio_cfg() during chip initialisation. It is released
only on the validation failure paths of those two functions. When a
valid configuration is kept, nothing frees it: qla2x00_mem_free(), the
common teardown helper, does not know about it.

The buffer is therefore leaked on every driver unbind or module unload
after a valid priority configuration was read from flash or set through
the BSG interface, and on a failed probe after chip initialisation.

Free it in qla2x00_mem_free() and clear the pointer, like the other
buffers released there.

Fixes: 09ff701a177b ("[SCSI] qla2xxx: Add APEX support.")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Evidence that the bug can trigger:
    qla2x00_initialize_adapter() path -> qla24xx_read_fcp_prio_cfg() (qla_sup.c:4430, called
    from qla_init.c:2898) and the BSG command QLFC_FCP_PRIO_SET_CONFIG
    (qla_bsg.c:234) vmalloc() ha->fcp_prio_cfg; vfree() exists only on validation failure
    (qla_bsg.c:258, qla_sup.c:4464). qla2x00_remove_one()/probe_failed ->
    qla2x00_free_device() -> qla2x00_mem_free() never frees it. Any controller whose flash
    has a valid FCP priority config leaks it per unbind/unload.
    
Similar fixes:
    - f305a7b6ca21 scsi: mpi3mr: Fix throttle_groups memory leak (missing release in the free path)
    - dc035d4e934e scsi: qla2xxx: Avoid that qla2x00_mem_free() crashes if called twice (shows mem_free must NULL freed pointers, done here)
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/qla2xxx/qla_os.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/scsi/qla2xxx/qla_os.c b/drivers/scsi/qla2xxx/qla_os.c
index 3c412c7fb6fe..89a35c2f5aac 100644
--- a/drivers/scsi/qla2xxx/qla_os.c
+++ b/drivers/scsi/qla2xxx/qla_os.c
@@ -5189,6 +5189,8 @@ qla2x00_mem_free(struct qla_hw_data *ha)
 
 	vfree(ha->optrom_buffer);
 	ha->optrom_buffer = NULL;
+	vfree(ha->fcp_prio_cfg);
+	ha->fcp_prio_cfg = NULL;
 	kfree(ha->nvram);
 	ha->nvram = NULL;
 	ha->fiv = NULL;
-- 
2.43.0

