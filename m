Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020770;
	b=a+LggyAKO8L2Bv5/gXzzb0hEe4oCuZN6+2+zJA9zRBGJk8B9dvO798XzlzITfsqgxtN/
	 q7WoDSDE6sMPYn5xxO+j2OsOI6LulQYv9V0kkaxaosWLvebQTIw/q9taEECek3JKSJLK1
	 XsLzElW1b9ZX6Svyz9UYdYfBCm7qogB/u3wyQVpimDu1xcTSZ+wcDDZ/p2SB0FOKFj+6h
	 GcQ2CoHfaBXYovG8iYqS1gqz2tFhAxhjhvxV8DPiHgHtYxTAC26go4vsfq7UFOh9LVXSB
	 RiAElQSJS82d8z+ZWIcMVCNWeKz0yiYspiuwc28B2A0zJ0jRQiCEnZehm0zY5lnq/gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020770;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=7N+wDhH4OlZ/SbTVd8H906Xk1gNiRBa2/sko/eKWGQ4=;
	b=FF0l6Zi/T2WRTXZfihy5NEiiBknzxY1VVcp4+Ig2l6kLb5ukauFrR1/XlUEExoX7FhjF
	 JQHrTH92P3bI//gMtDY40TzUM4laW7rm7Yl/sfITS4h/HqB3yKiaEXdV87QIFv6rF+A2D
	 Xi0OEhpNYtTrBNoMse+tKG9//DbIssdqb1lcPj6gkXXft4vx01ZUZ7qJwR67RCf4hYBhr
	 HFFG3zPdABN5wrvgGCPBV1zX39tQ/IW0iPikUwSgleicS58j9e3D1EwDDpJkFe4sn8tGv
	 F+lSAdxoxAn0YE8ZLORFHzk5pXptGVwxsJk6oU64qFucsUV9BwbIN+/CBIGSXpBds5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=L7L0RSFR;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA765606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 10:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA765606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=L7L0RSFR
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so830589a91.0
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020769; x=1798625569;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7N+wDhH4OlZ/SbTVd8H906Xk1gNiRBa2/sko/eKWGQ4=;
        b=IapL+P7CHYRD8jethzJ2mqrx6uLlbXRci0Z9o17/L45Tfm5rwnGRP36qqhW68yIoik
         1Zc9fgpN4cWx1svIXjLnthB2PipAxoyeUc4pIO1+TVZNHxlZqv+mwj0k89OumRU2CR/J
         GOl9XZ5x7QtFDnM09INFwRcrLND8rbyj2dAILt/S1aGjUuKOIUhMenfKdgAcqaBo49Jm
         F0D62E+VJuKCw9Z3ZD5duLw+PVyMGgHotY47qzXvFIOkFzCt1B0fs+lX5PsHEBTmHJFp
         m1jkKFyxv2B/xxdPFShbI22/DXaDkodB9yVoBVuS9B2XJFWkL85TzStLmheElCRzXsdw
         ZETA==
X-Gm-Message-State: AB4q+uGV8FG86x4InjytMpi/1W9ssDrRnXLr5u1KEhk8odruwYilW7I9
	sFITxAEabCWm5S0/pcOGp+VF+8I+vUtvzvav4nRW59REBMHWsNbbmv5IL1JGCVZJovmCznvxbNH
	TqmCusqY1UycwI0F69o7D5AdAtmmcik40pAb7tuWt4KATiapJdUpGi2ttysWatiabnTnxpx5CcC
	Z/xpsSSfXpx+eWYsfRYDYCJSaCXSzI4EZuh6AH+fCbjV5hd+yMu7ZgZ2V+6NFdNni0RhGMCT90u
	p53L9kxqksbXO+g/7Q=
X-Gm-Gg: AZFdTZfC+vnc3MfEikXAbGcGEZgfKADKMxlpe34aqUYUJozgeQ/C5Vmp+lkXgdcClgR
	ftpLtaKEoTJxct2AhfSQ8YBpR/mtnLSTvy18ng+z1zIE8H8jLzYzenXMMo+j7lsCdOSUp0m23m+
	9oSGkELiWbiZOk0jXVwZ7AA56T6T1kJpsjAN6/EDcg0ZKEHk63RZIFc/lVc9XAgbYJDUFuIZAAT
	m55W5qri84SN/wiIz3dtoNFd3EG5cg8ZzVdJigA2rA7SkPopb++8k+l5mA4QSpDSQ/J4qvUGmuF
	9vyCLoKfPfkiptOQ4yYkvAUWlHf8wTFxUMHJiHHrZJ7q3OzRQAQUE6/5SI0JKrDZX4Lk8QoVN3y
	RnUUTZ5ydGIDgQkgXnVKgnsHTlUnF9BcZy+gAyBeq8rRWdMIbNx0cgXGTku7eLndm51pIUiuHU5
	AmP2s3SYXv1z7IukiWTNrvQeG6ye2REsb4FqGXMXJt713JgVHK
X-Received: by 2002:a17:90b:3d92:b0:3b9:58d1:660 with SMTP id 98e67ed59e1d1-3bbbb7c3b3dmr3771840a91.37.1798020768976;
        Wed, 23 Dec 2026 02:12:48 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9c7bc52b1sm7591033a91.4.2026.12.23.02.12.48
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:12:48 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f79fd09dcdso1858845ad.2
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798020767; x=1798625567; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7N+wDhH4OlZ/SbTVd8H906Xk1gNiRBa2/sko/eKWGQ4=;
        b=L7L0RSFR4sg19mWaM1ohyvlZ1/bPW46OmQPmPBJxRnTER75rmLYFCOCHi25Af7Rbdt
         7uDFZIpzSei3jG1VvWQ8DjoZwo4G+rMAM4WNpsXQheMXf7Jhh4T8Tzb4Sd00kCVm/v+h
         j0uj8XszqTECzkpi+yU/m2I9bFPNc5E6E6oSc=
X-Received: by 2002:a17:903:8c7:b0:2f7:6f39:8ed0 with SMTP id d9443c01a7336-2f77228c2ccmr46372675ad.12.1798020767482;
        Wed, 23 Dec 2026 02:12:47 -0800 (PST)
X-Received: by 2002:a17:903:8c7:b0:2f7:6f39:8ed0 with SMTP id d9443c01a7336-2f77228c2ccmr46372435ad.12.1798020766985;
        Wed, 23 Dec 2026 02:12:46 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm18166995ad.32.2026.12.23.02.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:46 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 09/12] scsi: megaraid_sas: avoid can_queue underflow when firmware reports zero commands
Date: Wed, 23 Dec 2026 23:52:13 +0530
Message-ID: <20261223182216.16251-10-sweeti.vandure@broadcom.com>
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

A firmware-reported command count is decremented without checking for
zero first, so a zero report underflows the count and drives an
oversized allocation.

Fail when firmware reports zero commands: probe fails cleanly and a
reset retries without changing the queue depth.

Fixes: 308ec459bc19 ("megaraid_sas: Dual queue depth support")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
Changes in v2:
 - Return -EINVAL from megasas_fusion_update_can_queue() when firmware
   reports zero commands, and fail probe or retry the reset, instead of
   substituting a queue depth.

 drivers/scsi/megaraid/megaraid_sas_fusion.c | 24 ++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_fusion.c b/drivers/scsi/megaraid/megaraid_sas_fusion.c
index 056cbe50e19e..190866fa1da1 100644
--- a/drivers/scsi/megaraid/megaraid_sas_fusion.c
+++ b/drivers/scsi/megaraid/megaraid_sas_fusion.c
@@ -337,8 +337,9 @@ megasas_fire_cmd_fusion(struct megasas_instance *instance,
  * Firmware upgrade case will be skipped because underlying firmware has
  * more resource than exposed to the OS.
  *
+ * Return: 0 on success, -EINVAL if firmware reports zero max commands.
  */
-static void
+static int
 megasas_fusion_update_can_queue(struct megasas_instance *instance, int fw_boot_context)
 {
 	u16 cur_max_fw_cmds = 0;
@@ -356,6 +357,19 @@ megasas_fusion_update_can_queue(struct megasas_instance *instance, int fw_boot_c
 		ldio_threshold =
 			(instance->instancet->read_fw_status_reg(instance) & 0x00FFFF) - MEGASAS_FUSION_IOCTL_CMDS;
 
+	/*
+	 * cur_max_fw_cmds is derived from firmware-writable MMIO registers.
+	 * If firmware reports 0, the "cur_max_fw_cmds - 1" below would
+	 * underflow this u16 to 0xFFFF and size cmd_list and
+	 * host->can_queue from it. Fail instead, so probe fails cleanly and
+	 * OCR retries without changing the queue depth.
+	 */
+	if (!cur_max_fw_cmds) {
+		dev_err(&instance->pdev->dev,
+			"Firmware reports zero max commands\n");
+		return -EINVAL;
+	}
+
 	dev_info(&instance->pdev->dev,
 		 "Current firmware supports maximum commands: %d\t LDIO threshold: %d\n",
 		 cur_max_fw_cmds, ldio_threshold);
@@ -383,6 +397,8 @@ megasas_fusion_update_can_queue(struct megasas_instance *instance, int fw_boot_c
 		*/
 		instance->max_fw_cmds = instance->max_fw_cmds-1;
 	}
+
+	return 0;
 }
 
 static inline void
@@ -1800,7 +1816,8 @@ megasas_init_adapter_fusion(struct megasas_instance *instance)
 
 	fusion = instance->ctrl_context;
 
-	megasas_fusion_update_can_queue(instance, PROBE_CONTEXT);
+	if (megasas_fusion_update_can_queue(instance, PROBE_CONTEXT))
+		return 1;
 
 	/*
 	 * Only Driver's internal DCMDs and IOCTL DCMDs needs to have MFI frames
@@ -5073,7 +5090,8 @@ int megasas_reset_fusion(struct Scsi_Host *shost, int reason)
 				continue;
 			}
 			megasas_reset_reply_desc(instance);
-			megasas_fusion_update_can_queue(instance, OCR_CONTEXT);
+			if (megasas_fusion_update_can_queue(instance, OCR_CONTEXT))
+				continue;
 
 			if (megasas_ioc_init_fusion(instance)) {
 				continue;
-- 
2.52.1

