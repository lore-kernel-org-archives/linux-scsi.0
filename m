Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020756;
	b=TSiZ+9BOuaDfD0m+9yE7eS/X0/HffXLLFBgQ0l1aM7HgNngmpJhV97/8wn8lTYf3MFJu
	 l2RVUe0r7hi9P/3x0uK54eYhK+wyfWGgiKn9a8djGqsHZ96KsDQQbLcM3RAcAKkULrQL0
	 lYsAdqTjRzZ4HTgfoTicBAPBRjWTQJDniZcR+4q87Qy+ywl6GZ06jLWEj3LNhjLZ17jyr
	 65ERiRtl5EHu/hBuefBiMjs1NOHKvuSVkU9flLFRA3YCeFUjZlCd7iIfdE3nvNW0GtGaV
	 xtNYOYGX6lG3Cxy//+Bum6hKA1bc7MmYZ44+MEkYCz3YDdyyncDJeE7u4PGa2fY0vVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020756;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=anR50kFb+r4sNdVMIt5X7MEmjCijmqOUaOHw50fCpDA=;
	b=ubJgTrmUSWh6aUTNdGUlzxK3VWO9U2GoGegds3dgxB1w3R2QJFfIv8yuZIu8e6UpR6BT
	 LWSqd8mqRl3rHk7qnTIARlERLmL2RxGZnyF3a4kX85GdkhESdQ87HK8cIuCbxIkxJSDQr
	 aqKgujFRE0EfYATkxTVqmrgduHQdWEWFOLTvSu8PM7GQzzrNd2Pk9qq/luHCLKTOquBjB
	 VnKz0EDs98ZWTBHgdbE51z39r+5jXt0Uhp7F3zcr1JjgZKPixKEFQexJiOyQXr8YLQcEk
	 nrV523H3LXHwcVzYJx+jAhBVvrVjH8PR1xYN5In+tn8/UNvt1C2LZK4PghtcD2x8J3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dGx8sxc7;
	arc=none smtp.remote-ip=209.85.221.228
Received: from mail-vk1-f228.google.com (mail-vk1-f228.google.com [209.85.221.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B18606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 10:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B18606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dGx8sxc7
Received: by mail-vk1-f228.google.com with SMTP id 71dfb90a1353d-5f031bfe1c6so1000859e0c.1
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020755; x=1798625555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=anR50kFb+r4sNdVMIt5X7MEmjCijmqOUaOHw50fCpDA=;
        b=HU3tkHMLnOo/DYBWO/BTDHLd0y/b57LxJZJa07tr/YGTyH5FymGAGtZ9BX+yzG18ZF
         ncu/phDP0ont6NhUGe39Ko5VQVmyS3WEywd3mwHjLf3y39pRfF2cSrkIS9bb7v+o4RgQ
         8c/Qu2r0FTIth9rSCxssCAzEGj6O+/3ZDggl7ZpU8Mv0FU1sR9ZkUFFH9nP6Z9ib7MrD
         QLCr9xqoNePPyKFa8o0TgJDXQR0Y6XsJOTb5uwZ7XotOlHj9h5++MI5y1whamwIC9Qh5
         N4o6Qsq+n1K3Je6NJFTmZNFcTb6huo9DEbFRDzySzsGzp/dkgOCp3+w1nXsXKz41xpCw
         kq+g==
X-Gm-Message-State: AB4q+uG09Da4268M/Pl1F6A8HcgEwnv8P3UWviwWBNNJj3pvw9Y/Ynha
	QY5GL4AWHw/B3/8hxEZBdXeZ+pSLIgArEwKx04fIl6HoUDovFt6u/o9R8lmhs2zJ631AG8kTcFd
	EO2uKt4QjCxAJsJ0HGfHf00zMUi+FOcR0KAsmVOcMXrAiThCijt9HNqtVq3ZIKA4DQTH5wqsKey
	x4YBhKJoPTRcUJFTXIGogu5qBwNwSNdSR2pz3LxY6avzbEUf9Ql3N/Py7HJvoJFxmThK1/1u15O
	IrFnwa7HMgh6qUmxQ8=
X-Gm-Gg: AZFdTZcNYVoLFvgBFoo3ylSFHoxoV3DFm11v5GKm4gaNk8rE8aoCPoM4JClO2TCG1W+
	7NzelEqIQCnk32Z1RnkoREfCww2gn0cavD30p1fSnoKfvQrdYHAqWvK9JjHVHIoeip7Wb2DXY4D
	s+xNTDPuUPC7eV3IFgiiUzXfhTvHnjGiC0EAvu5b3AQVuYMj7DgzB8U6+MtfR0NNU5LDz3mV6ed
	LmFR5rFATI6e6NmHNXOvc3+abxd3h7YaqVBB2l114w25FN7CFvi+Dsu/wpDBD0LL7qdc3O0XvnF
	itdg5+B9iwFgUvX04N57ml5Moji6S0ETo4hRuwtstvQE9esfmG9cTWOyXl9gGlUw7vefDtH7lnv
	i0oSH8KFhP6FawWxXo5nszW3MkXvpVkao4FqY1U84eBRexWaImC/S4Q+Mv8sb5k4cxrqpGSe7pu
	JhAqx8RQUaEA9f6aZRceebjzM2fJ3pANg3oucDdgCkrohL06bL
X-Received: by 2002:a05:6122:d21:b0:5f0:18c7:6dff with SMTP id 71dfb90a1353d-5f1f4be6b90mr1808129e0c.13.1798020755229;
        Wed, 23 Dec 2026 02:12:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 71dfb90a1353d-5f1d9062fb5sm373707e0c.19.2026.12.23.02.12.34
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:12:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f17334f36fso16556765ad.3
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798020754; x=1798625554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=anR50kFb+r4sNdVMIt5X7MEmjCijmqOUaOHw50fCpDA=;
        b=dGx8sxc7VvkDzQVmIUwZwDvIw7l6EcR9R0RLR0q6UIBqV2lbggA0HZOTt8XMt0Pw9W
         RluX7PEaYQPWra8UB5OmjYSbyqQY07IIXScxewrj5meSmYQnIhfIK2Y6EaEC4R/6Uiky
         IBEZ98vDWUMskhgyrWTKvYHRkfIUi6rCsV9Dc=
X-Received: by 2002:a17:903:384d:b0:2dd:c053:82f1 with SMTP id d9443c01a7336-2f772147465mr42505975ad.40.1798020754058;
        Wed, 23 Dec 2026 02:12:34 -0800 (PST)
X-Received: by 2002:a17:903:384d:b0:2dd:c053:82f1 with SMTP id d9443c01a7336-2f772147465mr42505695ad.40.1798020753504;
        Wed, 23 Dec 2026 02:12:33 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm18166995ad.32.2026.12.23.02.12.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:33 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 06/12] scsi: megaraid_sas: bound RAID map descriptor element counts in MR_PopulateDrvRaidMap
Date: Wed, 23 Dec 2026 23:52:10 +0530
Message-ID: <20261223182216.16251-7-sweeti.vandure@broadcom.com>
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

Firmware-supplied RAID map descriptor element counts are used to size
several array copies without validating them against the destination
arrays' capacity, so an oversized count overflows the arrays.

Reject a map whose element count exceeds its destination array's
capacity, as the other RAID map layouts already do, so that
MR_ValidateMapInfo() fails and fast path stays disabled instead of
running on a truncated map.

Fixes: d889344e4e59 ("scsi: megaraid_sas: Dynamic Raid Map Changes for SAS3.5 Generic Megaraid Controllers")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
Changes in v2:
 - Return 1 for an oversized element count instead of clamping it, so
   MR_ValidateMapInfo() fails and fast path stays disabled.

 drivers/scsi/megaraid/megaraid_sas_fp.c | 34 ++++++++++++++++++++++---
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_fp.c b/drivers/scsi/megaraid/megaraid_sas_fp.c
index b8b388a4e28f..394a1a41323e 100644
--- a/drivers/scsi/megaraid/megaraid_sas_fp.c
+++ b/drivers/scsi/megaraid/megaraid_sas_fp.c
@@ -195,34 +195,60 @@ static int MR_PopulateDrvRaidMap(struct megasas_instance *instance, u64 map_id)
 			le32_to_cpu(fw_map_dyn->desc_table_size);
 
 		for (i = 0; i < le32_to_cpu(fw_map_dyn->desc_table_num_elements); ++i) {
+			u32 desc_elems = le32_to_cpu(desc_table->raid_map_desc_elements);
+
 			switch (le32_to_cpu(desc_table->raid_map_desc_type)) {
 			case RAID_MAP_DESC_TYPE_DEVHDL_INFO:
+				if (desc_elems > MAX_RAIDMAP_PHYSICAL_DEVICES_DYN) {
+					dev_warn_ratelimited(&instance->pdev->dev,
+							     "RAID map descriptor has too many elements (%u)\n",
+							     desc_elems);
+					return 1;
+				}
 				fw_map_dyn->dev_hndl_info =
 				(struct MR_DEV_HANDLE_INFO *)(raid_map_data + le32_to_cpu(desc_table->raid_map_desc_offset));
 				memcpy(pDrvRaidMap->devHndlInfo,
 					fw_map_dyn->dev_hndl_info,
 					sizeof(struct MR_DEV_HANDLE_INFO) *
-					le32_to_cpu(desc_table->raid_map_desc_elements));
+					desc_elems);
 			break;
 			case RAID_MAP_DESC_TYPE_TGTID_INFO:
+				if (desc_elems > MAX_LOGICAL_DRIVES_DYN) {
+					dev_warn_ratelimited(&instance->pdev->dev,
+							     "RAID map descriptor has too many elements (%u)\n",
+							     desc_elems);
+					return 1;
+				}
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
+				if (desc_elems > MAX_API_ARRAYS_DYN) {
+					dev_warn_ratelimited(&instance->pdev->dev,
+							     "RAID map descriptor has too many elements (%u)\n",
+							     desc_elems);
+					return 1;
+				}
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
+				if (desc_elems > MAX_LOGICAL_DRIVES_DYN) {
+					dev_warn_ratelimited(&instance->pdev->dev,
+							     "RAID map descriptor has too many elements (%u)\n",
+							     desc_elems);
+					return 1;
+				}
 				fw_map_dyn->ld_span_map =
 					(struct MR_LD_SPAN_MAP *)
 					(raid_map_data +
@@ -230,7 +256,7 @@ static int MR_PopulateDrvRaidMap(struct megasas_instance *instance, u64 map_id)
 				memcpy(pDrvRaidMap->ldSpanMap,
 				       fw_map_dyn->ld_span_map,
 				       sizeof(struct MR_LD_SPAN_MAP) *
-				       le32_to_cpu(desc_table->raid_map_desc_elements));
+				       desc_elems);
 			break;
 			default:
 				dev_dbg(&instance->pdev->dev, "wrong number of desctableElements %d\n",
-- 
2.52.1

