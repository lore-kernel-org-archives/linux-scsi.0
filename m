Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873974;
	b=wi6ZUkgDzxVRzGXHHU4BRKkW8oULwiXVrQaOTFfYIy1Hu8ROTfMQwqCccuMqP/9sXPKJ
	 V9YtmzWN/mP+Chy5bc/A/VTMlxw8KnN/9jQxBK28u+7Z2e7B8uL7hJfNtiAa2HF2O8ONS
	 Lv9cgIGZwH1aKdeIhOME0gCJmz1UG1K2UVuDpFIaJ/4w75uJe6r03uQ9i9OFJmIgHYCBo
	 r5HpJIuxs/MnD9TaWHnCJfkR/rFj6oQb3RYbbFyjFxX0KdYV7wtlf7VMnbjNvBSSMrA5a
	 xbBKe/iJfvU6QN9PIboo36oE3MdZVRy15/+An4sg6DM6XPdSAwmp0ZXhrvBFfK2v5tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873974;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=z/2nY5bsG1/aI7obyrwZv0IK1wLfZIv+Pd8C9iQFd4Y=;
	b=IfD5MVj3Ah2dpJloGQxSzea9PVzobdheB4gaIIcG+8u6MRtVu7+F+ZiiREI91U5ZPCVL
	 QnPeZFId4bqPzBhP0mm4EDIOGiVVD8pR5qyWfYN+HP0/wJ+mVodD+9qM076iMUHwXd1Xe
	 PMH9dWMjuYQl/qtkZc/9LlYsZVQs/ed36CIAsIcnOMV0N3LsL9+xOVT2VZg1eDXj8ceWv
	 MbTGlrY8RWNHJSHvIFVGP/lG4AQFC4dZ7LOmceyyTP4vfDxllXBg8mglzBAzfWsNboTWL
	 XOw6aDNWn8a2Fk/8/dm8cvWPjNPYUQ50U93+cc0q4r8qv8NtKyonTFtTAzCHgDlwU3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=It6F14qB;
	arc=none smtp.remote-ip=209.85.128.228
Received: from mail-yw1-f228.google.com (mail-yw1-f228.google.com [209.85.128.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62486074DBA
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 17:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E62486074DBA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=It6F14qB
Received: by mail-yw1-f228.google.com with SMTP id 00721157ae682-8b8fb9dcb2fso14371007b3.3
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:26:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873973; x=1798478773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z/2nY5bsG1/aI7obyrwZv0IK1wLfZIv+Pd8C9iQFd4Y=;
        b=NGFKQWIkxUCJ8TWropL4n1FZ04wZjH712pfiQBZixFyBvkL7wtCsND2rQh5TJLtZnf
         5/XQ0ZphoytyMVZCHDPUIpw4rR2TjW41+GMun4f5RuMcveElaxTHWF/Pcj4ri3l0+eIE
         OeGbQIrwHFLhP6zY9BMlX0RfwDL0D0YFR12R4Pv5NfSbSILo+IRwV5dVWJAKZWFAFDnN
         m4WKYQz23RbZS6z+Jfix/yLBFVCqXiGg0fnEWiXF40147n7vcUScd4ugPznpeoJKJEzC
         Pj1Y7ju3oB0cBmucAFSJeIV5RcQ9PPwnp5Y4h8SvP0loukL/u8l2x2Ls2RmUMgmzLPPV
         FpUg==
X-Gm-Message-State: AB4q+uEJZlb2D4aArs3gMJtQB86NpYh5Pwem++O1NRnQXyKuMmLKloEc
	jgZuZ5CD4X0bDOi/OUbT1TYQbp/Vw3FLYiqdO64jq+ErO3AcOTlE9S00g2UpUgv5FX9DeGDcDJz
	J4JVjm1yj2PolxxM6q7uq/6CdG/Zk7NpXKUpo3FpiVMgdi2GL/5DpW5tUJddAKfpEvAo9dAh3qr
	DASQiRC9M+NXyblEl+Lne6w8BHmiuOnyK3xuKTwFFijRb7Osloix/jlyprxcnM1+v0JAtaQvUXg
	z/7F2GmlOh5wO5vPPg=
X-Gm-Gg: AZFdTZcy/C2flzbc4ugSMtfyKOyphlViw1NO1+euRD5R+uhSIEVCnT/SFo9EcOmrB50
	z1Wrj8fDhHdFDr8axV08+J2Dqiu5+wnPYhTnSiZRDRyIU8DgNrwN6Anf6VIn/hUafvAEaFh67i7
	oNgyUjE62JZeOTTqQxp/Si28vngYrkpOnzzcGHNfGosOMXUYjoR05xaynRJudunqI6PkzjWdjiN
	UF2g+C72EPhrN72N2eBiI+M2LwLUgADzve3n4ns+28rdaEOgtK8z5TZQnGKAIfeTcEu1gtdBQ7K
	F0B5X2gQs+JIpQ/h1SynHqPkZIbPjFdgTh8O7JsxOXPV1s537vLyBjzEcCw44DyWCQypNga30AY
	U7pxOXz8qleYPchC5Tq7Gz5VsiwPwZkrl2zwB34PhV0mArO6bdzf3xzuqllSv0KUbuL2Hyr882V
	TblLTO/FKnEAY2ZbA+3VxJ+R9X4HXZdL19B4qzYTnl6QTjMGZg6hE=
X-Received: by 2002:a05:690c:7107:b0:8b9:894:d913 with SMTP id 00721157ae682-8b90894dac1mr9347907b3.38.1797873972754;
        Mon, 21 Dec 2026 09:26:12 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 00721157ae682-8b8e33ab425sm708077b3.48.2026.12.21.09.26.12
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:26:12 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5fdc87860so5599190c88.0
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797873971; x=1798478771; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z/2nY5bsG1/aI7obyrwZv0IK1wLfZIv+Pd8C9iQFd4Y=;
        b=It6F14qByL2mpzercwbkqJvmehvc8+0bfeaxIGmyPWY3a0Yr7+9bjF9o0MP6QkxRnd
         20ZEurfcrMRGQUVVf8hvxIyeFsWNZ1P654HkpQ6SJDKYRgM0262fd/xf0Mk+qc1PBEtR
         wrlO7zRgeRVYAws6FfV/8tJvVAUHV5agFiF+M=
X-Received: by 2002:a05:7023:88e:b0:1bc:64fe:a247 with SMTP id a92af1059eb24-1c150a8f171mr7325522c88.25.1797873971501;
        Mon, 21 Dec 2026 09:26:11 -0800 (PST)
X-Received: by 2002:a05:7023:88e:b0:1bc:64fe:a247 with SMTP id a92af1059eb24-1c150a8f171mr7325488c88.25.1797873970662;
        Mon, 21 Dec 2026 09:26:10 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.26.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:26:10 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 01/12] scsi: megaraid_sas: validate firmware device/target IDs before array indexing
Date: Tue, 22 Dec 2026 07:04:49 +0530
Message-ID: <20261222013500.1464892-2-sweeti.vandure@broadcom.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
References: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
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
 drivers/scsi/megaraid/megaraid_sas_base.c | 30 +++++++++++++++++++----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 8ffcc9a25fb0..75972a16097c 100644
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
+				dev_warn(&instance->pdev->dev,
+					 "Skipping PD entry %d with out of range deviceId 0x%x\n",
+					 pd_index, dev_id);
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
+					dev_warn(&instance->pdev->dev,
+						 "Skipping PD entry %d with out of range targetID 0x%x\n",
+						 i, target_id);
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
+					dev_warn(&instance->pdev->dev,
+						 "Skipping LD entry %d with out of range targetID 0x%x\n",
+						 i, target_id);
+					continue;
+				}
 				instance->ld_ids[target_id] = target_id;
 				if (megasas_dbg_lvl & LD_PD_DEBUG)
 					dev_info(&instance->pdev->dev,
