Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874003;
	b=lZhJp4NrKdtCmlPkdp6C48yxW6CeR8OLygAl3dTPigdxr4OzSfPZ+qzhUYZbkJRL2R+n
	 N3SM23bvKV9jMSTGkvTz2aEVMMM7JJyOSA/mOqKO57lNhjURBponsjJiRTYfPBvqjFzOf
	 NDs4F+aFBxYXlhwzsxLtLkCeiVC2fvcnlllqheuvNjv7lClFNe731TBc+scjgBZGITJ14
	 L7AEKpW7oWnFt5MY8P5UgnTIByiQoh1I+pGDeE9oViYU7Skas4sXFYmqs8Jl1Kc/tRzg1
	 7SwkRMNQrHlunbE49nIz06kIQJQ2CyGwJC/gQc3kkhQE/Oq3IUgiPrTY15BmPD8dOMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874003;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=eAEMbLLM4a8hF/hObazJMkvFDnVYmTv3tuCeNdgoVrE=;
	b=KimGtKfIRQ1hNZlnt0aCVI5ie07DXbryGodaNdXrojTBTi5mIC8JaI8clzqZC88UGb7J
	 8CDuxAdtgGSRJZgrggO6/Cczab5p7mphQvmJWdqO5JcilMKMCmYq0QJyj/XNCpyMhhWZQ
	 vcehoGW6WyCspF+ftJYplUYqpaPOPOeW6UMtJBT9P8mfQ1qeRs4NDtlflVkHxlSix0HMd
	 G0yj95L3YwG37bAnSj9MzIuifrIIYarZHJX7TsN9al7FOT8myxfq+FKguhrjKQY+3lnw9
	 zOAUiWIxvJS53Polm4T2mB6bTegt3K2VFiSu93tvXOb+93z3r5nzFfnNStbmBZkqwnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=bxCVsX1S;
	arc=none smtp.remote-ip=209.85.210.98
Received: from mail-ot1-f98.google.com (mail-ot1-f98.google.com [209.85.210.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144B1608D3FD
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 17:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 144B1608D3FD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=bxCVsX1S
Received: by mail-ot1-f98.google.com with SMTP id 46e09a7af769-8661bde0190so3092394a34.0
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:26:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874002; x=1798478802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eAEMbLLM4a8hF/hObazJMkvFDnVYmTv3tuCeNdgoVrE=;
        b=1WrtLZ+Q+cSSIMrlprmQ4/xEhZ4ssYkt1TYxf8MUDdiPJ8DCgbOFWH1XQ1NSPBb865
         Dd7b5ioGlQJHYP7HjYdVjAiBJljVTlG5kv0FrmanCrgU8TT6f8uodP8ygWa+Et9yiUwH
         06rkW3jLF08a2QaLo5se6WjfqP+tGE8TfxE0uptavgNrWpeq8MyyAubJBevRVoZLzO+p
         1Sh1E/bL4jDTCo+g1LFfyibqtg5oaVW17qaj4G4yv9Iq0pVbv7MQAM+HszYd/oJdMEps
         EJZ/LLnFY4Npk+T93oWntoaYa+pnb8Jbi27+SZYmbaH9nOCRt8qSvsPP79c0EN1Ypq9W
         SWIg==
X-Gm-Message-State: AB4q+uGlwvh8yMGivut9HYuWb4e5qLu6A2dCORYW2B/XsAzjbtjF14HL
	ZE19ke/h0nkLQk2vDNg8u1RcjM9bUvrPqd8QjWxPiDefx52yLqiclfg/n4/nxkhf4ZgG0mbDfpy
	q1MdqBwKXNk4rIUH2EaVm/ymMlc60heJuZ4icq5R7a0TcBwGVrMVxkgQXVC67M00Zk/VzEOwsOQ
	JOnEabcNqgA86ywIS5LlrczHeJA+vQKAD+8WDMC+WPbC5AnFP3q8/Q7vsEsv5m2leoEbo3iNyEa
	9MA33eAShJPs8S8iFs=
X-Gm-Gg: AZFdTZcMXdBIsmicHjkwfzKnRsfj4wqhEiqwPbjN6J0ytFV1+4b5098oqdEE8QiuusX
	Q4aA8VMABo37kd7sgEeql3aPuDVL4JhgdIsL/lJJoD0PK7TV5il2ErZyps6A/A/AKO42P545jZK
	WL7l+ULfZvhNmXqcyJbbXLxx9MZPGp/JQ+A2xeK5Ysdl6LGonWZZssuhTFBBJMexGk8RauVT9Ct
	vBNW/2A05uCJxH/TqK7AZHO2nHm40xEwNkHZe9ftTaRMpEbR6ARyuJKKNULutFHGIphzIWZcIFu
	C1UULy50wjnVLOufw2MrQzxG4xEIGLpiYtjvsyM7N8pytUc7OfNBxeRTYC+J8C3h1ry43fhJqE0
	ja7cKQxOJjYfpTcc9cgljSeAWvxkMrS7IWTH3BVh2VRFCnzPpAExWv3iHPHyoeTzoINlOpcZPGh
	nxte1qRurBIwMWz3kQwETUT8WH3oTntCXeW0irwbCCt1nlKQAm410=
X-Received: by 2002:a05:6830:2701:b0:864:4b95:5706 with SMTP id 46e09a7af769-8664ba898cemr6526050a34.23.1797874001922;
        Mon, 21 Dec 2026 09:26:41 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 46e09a7af769-8664d0a3b7bsm388442a34.3.2026.12.21.09.26.41
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:26:41 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5fdc87a7eso4457858c88.1
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797874000; x=1798478800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eAEMbLLM4a8hF/hObazJMkvFDnVYmTv3tuCeNdgoVrE=;
        b=bxCVsX1Sckj3wDqFelEa1XLCLP72uadrjPJNte121DDgAEYcyZJ+3ArCnY4AoH4Pic
         x2btRorQIywN14Gs1LZEp2+VczSj5lhd/ITsGz+nclL6yNk7osff8JokpeFsI88Tgm9v
         j6YERW5oDFubo0Kab2cBVNNOC6/r1evTCpWj0=
X-Received: by 2002:a05:7023:c9cb:20b0:1b5:dc3:209b with SMTP id a92af1059eb24-1c1502dbd06mr6961665c88.22.1797874000197;
        Mon, 21 Dec 2026 09:26:40 -0800 (PST)
X-Received: by 2002:a05:7023:c9cb:20b0:1b5:dc3:209b with SMTP id a92af1059eb24-1c1502dbd06mr6961616c88.22.1797873999454;
        Mon, 21 Dec 2026 09:26:39 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.26.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:26:39 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 06/12] scsi: megaraid_sas: bound RAID map descriptor element counts in MR_PopulateDrvRaidMap
Date: Tue, 22 Dec 2026 07:04:54 +0530
Message-ID: <20261222013500.1464892-7-sweeti.vandure@broadcom.com>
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

Firmware-supplied RAID map descriptor element counts are used to size
several array copies without validating them against the destination
arrays' capacity, so an oversized count overflows the arrays.

Clamp each element count to its destination array's capacity.

Fixes: d889344e4e59 ("scsi: megaraid_sas: Dynamic Raid Map Changes for SAS3.5 Generic Megaraid Controllers")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_fp.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_fp.c b/drivers/scsi/megaraid/megaraid_sas_fp.c
index b8b388a4e28f..63c2f8518cb0 100644
--- a/drivers/scsi/megaraid/megaraid_sas_fp.c
+++ b/drivers/scsi/megaraid/megaraid_sas_fp.c
@@ -195,34 +195,44 @@ static int MR_PopulateDrvRaidMap(struct megasas_instance *instance, u64 map_id)
 			le32_to_cpu(fw_map_dyn->desc_table_size);
 
 		for (i = 0; i < le32_to_cpu(fw_map_dyn->desc_table_num_elements); ++i) {
+			u32 desc_elems = le32_to_cpu(desc_table->raid_map_desc_elements);
+
 			switch (le32_to_cpu(desc_table->raid_map_desc_type)) {
 			case RAID_MAP_DESC_TYPE_DEVHDL_INFO:
+				desc_elems = min_t(u32, desc_elems,
+						   MAX_RAIDMAP_PHYSICAL_DEVICES_DYN);
 				fw_map_dyn->dev_hndl_info =
 				(struct MR_DEV_HANDLE_INFO *)(raid_map_data + le32_to_cpu(desc_table->raid_map_desc_offset));
 				memcpy(pDrvRaidMap->devHndlInfo,
 					fw_map_dyn->dev_hndl_info,
 					sizeof(struct MR_DEV_HANDLE_INFO) *
-					le32_to_cpu(desc_table->raid_map_desc_elements));
+					desc_elems);
 			break;
 			case RAID_MAP_DESC_TYPE_TGTID_INFO:
+				desc_elems = min_t(u32, desc_elems,
+						   MAX_LOGICAL_DRIVES_DYN);
 				fw_map_dyn->ld_tgt_id_to_ld =
 					(u16 *)(raid_map_data +
 					le32_to_cpu(desc_table->raid_map_desc_offset));
-				for (j = 0; j < le32_to_cpu(desc_table->raid_map_desc_elements); j++) {
+				for (j = 0; j < desc_elems; j++) {
 					pDrvRaidMap->ldTgtIdToLd[j] =
 						le16_to_cpu(fw_map_dyn->ld_tgt_id_to_ld[j]);
 				}
 			break;
 			case RAID_MAP_DESC_TYPE_ARRAY_INFO:
+				desc_elems = min_t(u32, desc_elems,
+						   MAX_API_ARRAYS_DYN);
 				fw_map_dyn->ar_map_info =
 					(struct MR_ARRAY_INFO *)
 					(raid_map_data + le32_to_cpu(desc_table->raid_map_desc_offset));
 				memcpy(pDrvRaidMap->arMapInfo,
 				       fw_map_dyn->ar_map_info,
 				       sizeof(struct MR_ARRAY_INFO) *
-				       le32_to_cpu(desc_table->raid_map_desc_elements));
+				       desc_elems);
 			break;
 			case RAID_MAP_DESC_TYPE_SPAN_INFO:
+				desc_elems = min_t(u32, desc_elems,
+						   MAX_LOGICAL_DRIVES_DYN);
 				fw_map_dyn->ld_span_map =
 					(struct MR_LD_SPAN_MAP *)
 					(raid_map_data +
@@ -230,7 +240,7 @@ static int MR_PopulateDrvRaidMap(struct megasas_instance *instance, u64 map_id)
 				memcpy(pDrvRaidMap->ldSpanMap,
 				       fw_map_dyn->ld_span_map,
 				       sizeof(struct MR_LD_SPAN_MAP) *
-				       le32_to_cpu(desc_table->raid_map_desc_elements));
+				       desc_elems);
 			break;
 			default:
 				dev_dbg(&instance->pdev->dev, "wrong number of desctableElements %d\n",
