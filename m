Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098593;
	b=2Faf8f53g/Bf0b4+Ad5JwdehiW3Sf7IwDxJorb6KOtUIugnBqP4Dholk65LMVu2CSyhI
	 KlQFV637n3OvHTzTVI9dUP1kNKdSvLwhW8WKu/ZTuSU0dmFma5TH2D7KzVL+ix7FEgPqY
	 ac4cgCsR3OGNglzsDwq9eiuGWHS4PZF0LXahWGVLQ9pvtSGPZtm97tOpLmDLXx5UgiLKf
	 UaRlSWAVJsAbdZPfYUvC6/UJWhSZzElXadY6D2AHksSwBQEQZhpovcrvKFzb5n/3K31yh
	 51s3l0lxm/AT6Q68HNWjb6gMFTeSpJZiccX91Z79Z7VVR/NMgeLD0Vvt1UPYy5cbnsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=EaOpr3pQTuH11cLFQBOQhyIHUBXn17Atp4IljUUj8Dk=;
	b=1g/SKtJvWtSmi53lbf3p/BsBzN850S+AkTJGim8hPwCj4YTdtxXT9LCLr/DyxqnpqRSd
	 xl1EboVuc2cu0CLRhc3WZZ6hTM/E/Q0Zv320KI6sZJgmSuPzk3wkR1y1Abtl8MhkxPxTG
	 8Ot1dyWWb3rO0ju8cXDsMa4VawMEWiyPs/wlDejOms2yTelmmcXJlkFcAw6nvTAoVpAmo
	 CcbsgU3UshRgizAFhQ6EvsFWVVRXc7yAiuyvQftnffStpjLkqRmkyocsWiIadyJP9r4gb
	 ovWZiPsjaOtsrOlLFwVmlEkzpSuEcAaJlPDzoAPxP7L2Cwr0ApxDesWpB74ksyPCKVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iDhPioQa;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E56606A321
	for <linux-scsi@vger.kernel.org>; Thu, 24 Dec 2026 07:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E56606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iDhPioQa
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f71330bc20so24154955ad.0
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 23:49:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798098592; x=1798703392; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EaOpr3pQTuH11cLFQBOQhyIHUBXn17Atp4IljUUj8Dk=;
        b=iDhPioQa7NBtv4Qh9dns+/3/kqiJT9rtW6jhfBV8dNvl+5d8ZlgQ44PftkA0FEeTSr
         mY/AAJTSRWu6/sxpptfXGvLxF3x5jAewu0fpyCpo0i6m+4TLjppnQysDNhpB88S0R6IH
         TAod7patnGRLABulHoPAtKeINhqM81CLCL9xJb2ZfTZ/B7OCKtPVDg1rpyVurlUpPHXO
         Pe0Y5mNuE0abB9H4Fe/oGu2jMaqxe4ZsOjKvjhzRGMJUJDxMEMrF+YTo7Db340vWxTD5
         DTUwFSDGXrzxi+elPpMPfKa9rnZWdOJNAJ2NycDmiGtKXPkzTJ1kNdhalR/icHQiv2g4
         wp9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798098592; x=1798703392;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EaOpr3pQTuH11cLFQBOQhyIHUBXn17Atp4IljUUj8Dk=;
        b=zSSrwg3pk3V2TDvOWThKaB5p66EXdu397SPoFennWzhu973L3ABO8CACWy2ZBphQvz
         AdBiGwdKSSAQ3sA6VdC+hxO58wl49gUndPnTkuNBxE4TH1VV+5R/0JUKtyCy80LwJv2P
         O+4wLNqHGpbklojRkuMFdABlP6y4xCW8mH+4Iqwub+lJJWVUhZVMDSZvyeLmGHd0ocXC
         Tl0x99FFFiP2UP+lPzXp/OiMH2+86e+XfeySwhVndESoscVLs7YKDap8OLXhXta8rVYZ
         n8mQiJYQS3RjfkGT8DbNg7DrIo4c0tz6UWvoMgL9j0U2KfLWd7vxP5fXTPLucy97s2NE
         XpLA==
X-Gm-Message-State: AB4q+uFt2hPRz+q6FV9biCyv5qe4Ue5qOO84H2NmHTOWB6eEOVh3mfuG
	k3SwPBp3Qr6ZOrZJRafrJm2l7Iky49tExCxyuwJcxPIu+lUTga40B5WA
X-Gm-Gg: AZFdTZeJcbVmIrmuu18OBJmzSe2knV7IZLCzz9mytwfpDxqYUu1hrTtrS/uq+sBXCTv
	vZO6pG74jIeRscsieFM19XN0aORxzgSDpo0kLMjem5HIhi4PROM39GfU0R2ftHQVJq1zsXXxPol
	sD8kfpgSBTvzhhrf4lZu4EEv/JNA/T8HOqykJbGcRvsg74wZ0ELsPZIJB9tmSHUhbnKDH3sK5v/
	1GZad8Xtd+ho/rLluWAGiixrzP55FLrEhPzH8zkR0T89i2XMCS+KgfcG4BKEYHaP+Q6giVrSssX
	SQF2uxF2ma3WKQECc5KeZcsmwTiLBamg8JmObofuxwCW/YSiovtIh1WoUqh/7DrntljptvV5bgC
	+R2Oc2GrjuX6eSjXyQqg8qv+zf336HoBorgk6QEEU9CZYbkdogqOisoKVJX9q7c2WdxaeGt8yGx
	OCML+0AGwUJ114upVt2N7Sd0VnNdyF0STdWwLgu5SdXJwCTUNeUR5nkdxwOubM8MyW25fBDkq85
	gNG65IdNEX7aZrNMOWQONzvun5ie2LxlWG4FtcXkewvN3xmpwrKX0/Czgmn/TICFWxIQVIaTpo+
	bYzyuels18be9CxKASa7uTT99tXSyJotWv/Nvuhj1gzCQJihfJYTB8e95C+2mw==
X-Received: by 2002:a17:903:98d:b0:2f7:1a51:56cf with SMTP id d9443c01a7336-2f7722ffedemr75829115ad.18.1798098592071;
        Wed, 23 Dec 2026 23:49:52 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm109816165ad.67.2026.12.23.23.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:49:51 -0800 (PST)
Subject: [PATCH v3] scsi: lpfc: Fix vmid_priority_range leak when a vport is
 removed
From: Alex Guo <alexguo1023@gmail.com>
To: Paul Ely <paul.ely@broadcom.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 07:49:46 +0000
Message-ID: <179809858620.3834502.13977469147243155357@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

lpfc_vmid_res_alloc() allocates vport->vmid_priority_range with
bitmap_zalloc() when VMID is enabled. lpfc_vmid_vport_cleanup() frees the
other VMID buffers, but not this one. The only bitmap_free() of the field
is on the lpfc_create_port() failure path.

As a result the bitmap is leaked for every vport that had VMID enabled
when it is deleted, or when the driver is unbound or unloaded.

Freeing it during the vport removal is fragile, because a QFPA ELS command
may still be outstanding and lpfc_cmpl_els_qfpa() writes to the bitmap.
The bitmap has a fixed size of 256 bits, so embed it in struct lpfc_vport
instead. It then lives as long as the vport and needs no separate
allocation or free. The vport is part of the zeroed Scsi_Host allocation,
so the bitmap still starts out empty.

Fixes: 5e633302ace1 ("scsi: lpfc: vmid: Add support for VMID in mailbox command")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v3:
    - Embed the bitmap in struct lpfc_vport instead of freeing it at the end
      of the vport removal, where a late QFPA completion for an NPIV vport
      could still write to it (Sashiko review). New subject to match.
    - The v2 notes said that QFPA is only issued for the physical port. That
      was wrong: NPIV vports can inherit LPFC_VMID_ISSUE_QFPA from it.
    Changes in v2:
    - Free the bitmap at the end of the vport removal instead of in
      lpfc_vmid_vport_cleanup() (Sashiko review).
    - v2: https://lore.kernel.org/r/179802825210.3373102.13759231852035989493@gmail.com
    - v1: https://lore.kernel.org/r/179801259878.3140591.18386061914640511154@gmail.com
    
    Not fixed here: lpfc_vmid_set_cs_ctl_range() accepts max == 256 and then
    sets bit 256, one past the end of the bitmap. It did so before this patch
    as well.
    
    Similar fixes:
    - dc8e483f684a scsi: lpfc: Fix memory leak in lpfc_create_port() (same VMID allocations, on the create error path)
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/lpfc/lpfc.h      | 2 +-
 drivers/scsi/lpfc/lpfc_init.c | 9 ---------
 2 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc.h b/drivers/scsi/lpfc/lpfc.h
index b67ea1730dcf..5516049146b8 100644
--- a/drivers/scsi/lpfc/lpfc.h
+++ b/drivers/scsi/lpfc/lpfc.h
@@ -719,8 +719,8 @@ struct lpfc_vport {
 #define LPFC_VMID_PRIO_TAG_DISABLE	0 /* Disable */
 #define LPFC_VMID_PRIO_TAG_SUP_TARGETS	1 /* Allow supported targets only */
 #define LPFC_VMID_PRIO_TAG_ALL_TARGETS	2 /* Allow all targets */
-	unsigned long *vmid_priority_range;
 #define LPFC_VMID_MAX_PRIORITY_RANGE    256
+	DECLARE_BITMAP(vmid_priority_range, LPFC_VMID_MAX_PRIORITY_RANGE);
 #define LPFC_VMID_PRIORITY_BITMAP_SIZE  32
 	u8 vmid_flag;
 #define LPFC_VMID_IN_USE		0x1
diff --git a/drivers/scsi/lpfc/lpfc_init.c b/drivers/scsi/lpfc/lpfc_init.c
index 6df5f4e7c5d6..d77dce5e908d 100644
--- a/drivers/scsi/lpfc/lpfc_init.c
+++ b/drivers/scsi/lpfc/lpfc_init.c
@@ -4656,14 +4656,6 @@ lpfc_vmid_res_alloc(struct lpfc_hba *phba, struct lpfc_vport *vport)
 		vport->max_vmid = phba->cfg_max_vmid;
 		vport->cur_vmid_cnt = 0;
 
-		vport->vmid_priority_range = bitmap_zalloc
-			(LPFC_VMID_MAX_PRIORITY_RANGE, GFP_KERNEL);
-
-		if (!vport->vmid_priority_range) {
-			kfree(vport->vmid);
-			return -ENOMEM;
-		}
-
 		hash_init(vport->hash_table);
 	}
 	return 0;
@@ -4858,7 +4850,6 @@ lpfc_create_port(struct lpfc_hba *phba, int instance, struct device *dev)
 
 out_free_vmid:
 	kfree(vport->vmid);
-	bitmap_free(vport->vmid_priority_range);
 out_put_shost:
 	scsi_host_put(shost);
 out:
-- 
2.43.0

