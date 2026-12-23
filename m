Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020735;
	b=nZkFqg7CUUZiCiQzuTuYrYELt7DH61cyo0IDXSSMc7ZEHu06NVF0NGC2bAomgiX2XJ4G
	 uzbBQm4TqwhYThADCkZonBIl0yEnIF6piJX9MHlm5hBbTAnHDd6wERUmcwBMF7S7o7B5L
	 laK2xnbtcMgR7GELa3af87YIKVQB4vJQnziKXMYQ6BWh9SFdsDsKpPbW+VGVb9DjYfNzj
	 JXut2AFYbVuZmjHXEsn/++baUaCwLTYLZDb62TnJhjcYIY1L7n2sORr3x3ZxdDrbV+FrL
	 SKXpPEkjeWgOmvuUUMweI5BnbPsYHi3Y6pHI3zI+n0rfEWnFfcItQyn3sg/w7C55zqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020735;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=B0Cy/olFhKV7+Nnu/gTkCtWVwYtkCLX0aOR/JJTltFo=;
	b=G28L+2+op0KRH05/P157AqoP9S2Q2Q8UQR19EQDGwrrjQtf0TYWJAbTUYXTVMFfZVhuC
	 jEnLT9oYrHUFyE73Fo8Vf//yj69v4PC1m7Vg666YqN1hYpDeCmp+ilUa5xXK6/n2wRjQy
	 p1P99DFymmH0KA4mxnmq2PB4xeAbco1+kPtvz2MCXIeLMBtxj738LXn/7IZzXNbE5GBFj
	 nXFqyUHdlIcZTYAp11O52edc2AnmuuGLGVgq4V73iJcBBjsepDFzA0/1Ij+mj5tVao01f
	 ezNvqAx+J8k4NczYE3THLhiBxCyY/Mr8qRaYbD7iBbZTgr1apuWFMzhrkAfP5t1Sr5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DsFcs5I2;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA30606A333
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 10:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA30606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DsFcs5I2
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3bbeab7f0c3so214151a91.1
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020734; x=1798625534;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B0Cy/olFhKV7+Nnu/gTkCtWVwYtkCLX0aOR/JJTltFo=;
        b=DxCND0V8sBCDUI+vZoCTGZKmZ4p6yCsoJemdUSMZh2Y+c53UeE8A3Gh/Yd92eBQQEA
         JT4+MqnWiZLVtqoqBPl9sQN0FFtAu2ml8mlp9le8ATpnpyycFjbQpGkRBI1fr41uOQlv
         1wRnIKIEn3xYuG/7U60CCFPviVY+Hb6rsUU0ClPqkedl66ca0h/ohekue0Kl9RhIvMoL
         o4skedFd6vAQqqo3FICGWc2w8V48Lrxs2Sv15BcfHq3hkpg5zjyCr7DCrBft3mAjdyC4
         LUTDiece1pDKcWzB26ZhAP8Ncz2uKugVIXGGaxdPZRV3/BU49M16XUE7OH7CX9Lv4kDh
         Rpkg==
X-Gm-Message-State: AB4q+uFK5cloT8e1y/JS4EdVKGC3E+CcXtaQffukOAuUjBDNsxe+fQ9l
	Foh4XBF6NdAu5g0XsmAvRxDTPLBrE6C0fdp2BBmMeLR2mdGvo/yzkF6Kphttn8nK8IHlEhpJW5R
	qEkgVQsjhCE0wA0Ko7xmxfWHtH0YCD0N6b3ZgmOLw8rYVJuG9f5tBxTdSuoY2SvDBED8UJm9kwb
	KfgoFkAmK2zxR2YiOGKOFBuoNffkns4WeWmeq1cca0+lVRm9iBZUDcRyra6ydsdDATmJj+jccnh
	yxRHe5Zqp8TcruRT0E=
X-Gm-Gg: AZFdTZcI+ufc+otHFqkzN8ELjce1S4b9kebOzsBDPK9mDagh3qdfmMoTZDij5ByQu3y
	RSVl3ttBvmnT0HXG2HjyBte/2GA/uYZ/4Pd+fQalPffvfKmbq0pwpx2k19HSVLhzOTkdxidwCJX
	WNhveEV2t0A2ewle1+T4rEpR9thgjp6+ZtqQGus9HTLiAR7mBlJIhBYDH6+ln6EogRxJqjw0vAo
	jhNZA1Bw0UIAIaZzY1KMHorfPORAe17vSAz4REW4YHAYsyTBzOSdmk/nIe0vReCv9hc1+y0ZhN7
	yKPUqx8TwijADvhZhJsteGT8OEBPBhGFTDTHJ83UIhsTf8cvLyTqtU0eOb30paxfY9kWf2Aw+oc
	aMJbw8qqGR1QVRf9Wy0yk13Izgklm+I4eAo1SO1Dilk3pmKHNNtEzHJCjTU2dBRlphJFupZQm+d
	wt0aC0qlaaTtP2n7SH45DtmJjbEZ590AhCSFnZB+uQnbZZfnkVkJ0=
X-Received: by 2002:a17:90b:2f50:b0:3bb:97ba:fdd8 with SMTP id 98e67ed59e1d1-3bbbb5bf981mr3067046a91.27.1798020733990;
        Wed, 23 Dec 2026 02:12:13 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb6b9960absm6744099a91.5.2026.12.23.02.12.13
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:12:13 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f58b5fe292so18753645ad.1
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798020732; x=1798625532; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B0Cy/olFhKV7+Nnu/gTkCtWVwYtkCLX0aOR/JJTltFo=;
        b=DsFcs5I2W1rf36GupH3OrnnSf7NUwddeYFieszXCjpK52dIe+3OunczoOudOcK3BZF
         qi7Sy4WzzlPt47t4OtbCVm5FmOkvOisjdQvm5bisPNQ8V4Dyqk/PbAOoml5BxKXnGyLp
         wOVSN4GtKsomURMyaAl5ifYoYJ3qBG2JrQFSc=
X-Received: by 2002:a17:903:32c3:b0:2f5:a1c5:bdf5 with SMTP id d9443c01a7336-2f76549dc4fmr45532905ad.2.1798020732437;
        Wed, 23 Dec 2026 02:12:12 -0800 (PST)
X-Received: by 2002:a17:903:32c3:b0:2f5:a1c5:bdf5 with SMTP id d9443c01a7336-2f76549dc4fmr45532645ad.2.1798020731837;
        Wed, 23 Dec 2026 02:12:11 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm18166995ad.32.2026.12.23.02.12.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:11 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 01/12] scsi: megaraid_sas: validate firmware device/target IDs before array indexing
Date: Wed, 23 Dec 2026 23:52:05 +0530
Message-ID: <20261223182216.16251-2-sweeti.vandure@broadcom.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261223182216.16251-1-sweeti.vandure@broadcom.com>
References: <20261223182216.16251-1-sweeti.vandure@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

A firmware-supplied device/target ID is used directly as an array
index without checking it against the array bounds, so a misbehaving
controller can drive an out-of-bounds write.

Validate the ID before using it as an index.

Fixes: 81e403ce3c6a ("[SCSI] megaraid_sas: infrastructure to get PDs from FW")
Fixes: f6fe57310811 ("scsi: megaraid_sas: Add support for DEVICE_LIST DCMD in driver")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
Changes in v2:
 - Use dev_warn_ratelimited() for the out-of-range ID messages, as they
   can repeat for every entry of every query.

 drivers/scsi/megaraid/megaraid_sas_base.c | 30 +++++++++++++++++++----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 8ffcc9a25fb0..56dc3682f10a 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -4726,16 +4726,24 @@ megasas_get_pd_list(struct megasas_instance *instance)
 				MEGASAS_MAX_PD * sizeof(struct megasas_pd_list));
 
 		for (pd_index = 0; pd_index < le32_to_cpu(ci->count); pd_index++) {
-			instance->local_pd_list[le16_to_cpu(pd_addr->deviceId)].tid	=
-					le16_to_cpu(pd_addr->deviceId);
-			instance->local_pd_list[le16_to_cpu(pd_addr->deviceId)].driveType	=
+			u16 dev_id = le16_to_cpu(pd_addr->deviceId);
+
+			if (dev_id >= MEGASAS_MAX_PD) {
+				dev_warn_ratelimited(&instance->pdev->dev,
+						     "Skipping PD entry %d with out of range deviceId 0x%x\n",
+						     pd_index, dev_id);
+				pd_addr++;
+				continue;
+			}
+			instance->local_pd_list[dev_id].tid	= dev_id;
+			instance->local_pd_list[dev_id].driveType	=
 					pd_addr->scsiDevType;
-			instance->local_pd_list[le16_to_cpu(pd_addr->deviceId)].driveState	=
+			instance->local_pd_list[dev_id].driveState	=
 					MR_PD_STATE_SYSTEM;
 			if (megasas_dbg_lvl & LD_PD_DEBUG)
 				dev_info(&instance->pdev->dev,
 					 "PD%d: targetID: 0x%03x deviceType:0x%x\n",
-					 pd_index, le16_to_cpu(pd_addr->deviceId),
+					 pd_index, dev_id,
 					 pd_addr->scsiDevType);
 			pd_addr++;
 		}
@@ -5067,6 +5075,12 @@ megasas_host_device_list_query(struct megasas_instance *instance,
 		for (i = 0; i < count; i++) {
 			target_id = le16_to_cpu(ci->host_device_list[i].target_id);
 			if (ci->host_device_list[i].flags.u.bits.is_sys_pd) {
+				if (target_id >= MEGASAS_MAX_PD) {
+					dev_warn_ratelimited(&instance->pdev->dev,
+							     "Skipping PD entry %d with out of range targetID 0x%x\n",
+							     i, target_id);
+					continue;
+				}
 				instance->local_pd_list[target_id].tid = target_id;
 				instance->local_pd_list[target_id].driveType =
 						ci->host_device_list[i].scsi_type;
@@ -5077,6 +5091,12 @@ megasas_host_device_list_query(struct megasas_instance *instance,
 						 "Device %d: PD targetID: 0x%03x deviceType:0x%x\n",
 						 i, target_id, ci->host_device_list[i].scsi_type);
 			} else {
+				if (target_id >= MEGASAS_MAX_LD_IDS) {
+					dev_warn_ratelimited(&instance->pdev->dev,
+							     "Skipping LD entry %d with out of range targetID 0x%x\n",
+							     i, target_id);
+					continue;
+				}
 				instance->ld_ids[target_id] = target_id;
 				if (megasas_dbg_lvl & LD_PD_DEBUG)
 					dev_info(&instance->pdev->dev,
-- 
2.52.1

