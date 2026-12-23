Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020784;
	b=dNd41UjbBYv06UP/gCz/xVMMhU/hUYubS3+pdvxBLn+3/zWwUdl0NG14aSapOfgoPB3x
	 z7FpAK23Y3/8DAW+ygqo5ePvpP6IS5JnDnCebxsjamog0wmiAwPS+Sc6M/+sDg1G0rqCW
	 K91qMxvzLpJ9ftqetHX3f+HwFCtpJ7zA00qeGmiKEfbfMMnljeNzTGoizG+sJTrWk09dN
	 fp22CmnLVcxVN4F9Ik2bQG+c/+1yIkGxl/uRJIQfPajwivQOZKN+Vgp6FohAejEDNStao
	 C5VJzALTn6Jr7n6A5vcS2LRXXMDz3qaZdflY/tK7SI5AtpmMtUEruly6IUgOFcZ9DtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020784;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=AWHfbIH1JoQaoM0WmqNrXE5G+XzTBGM9iT3UTTemsqs=;
	b=UdrEjhTR3I7v0pn4dEhD1QKeMYsSBYxByQBZPMkZLrFpuUkirByhnz+qsvwxozy0ct8S
	 zyjJdOZhapYGxukNXuEomz/1ND1m8jmyYWK3aNZinxXPHm/mh9+kLriZ0IyVbyW22vmmd
	 iOnN2pcBzu/UeBUIMPhUv8+kpvIqu3jT1GZhZmL6k1tD6go+ZO35TUCihXWdzu6raWfh2
	 ewCEBufKNzAUlYpt75Cc6S3W6DG/I19c8kftm+Q2o9HrYrXQaL0LnjTgy3sPi1G09rM+H
	 NNF6KOH/QdYOttOw/hJVtccDsgWRmsNpPXbRyzGofX+2ispGfLy3tqbzAEZOEViv+vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dBNCqOrM;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02A4606A333
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 10:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A02A4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dBNCqOrM
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so881104a91.1
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:13:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020783; x=1798625583;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AWHfbIH1JoQaoM0WmqNrXE5G+XzTBGM9iT3UTTemsqs=;
        b=M5uJRbeMve227vOvelt8nzqk5ioynGREC/IxKM5yGi9M4sES8X9s7qSjdugYGGdkKv
         4fku0C6Ph09celANUs+KlkRkIUZUN+K/XpF1ZZYd+mIUstRCtDh1RzeKoLo9aYYTuqN0
         ZPBhAhAfcTH2Wh53z//AvGIjCOCHD7vPTbiwFpcwraJZJD1MYt7O7zHtbISliE5kJS+L
         OePSXoGGw8Kqd0p/TQfsq3N+Jfq5a68CPKpEtcQv5yegplUtwpkgvSfCL9nNNgFzuDtQ
         q6Rs9MQVGH6qo+CWLfqLGZtU62R2ww3xGA9pJ4o65gig36cTPiutc7aUwOAAQoOj3KQi
         YPOQ==
X-Gm-Message-State: AB4q+uGTIYgIFMsKD9rTKvgxOmNDoXv7Z2EvvtbmQNf9IVTpiAQSW346
	4uOIWV048v6Htid5cF0/SQWpMwxWIjIfVUWlE6tE8bMI6XV1PS7WekHkx/RCGccJ9B2ghOUdkVP
	Z0F8OYwrY4xtSYdrqcjh9MIy02qOmVSey4uO1/jJs94gsuPG3HmcNnZl9UQu6uI//240JTZnGek
	MMKpGNQ/4SoMlPFfyEift1fLme0pN+GAJxTtVX/rGtLWtCxmVqhk4yPm401T93eQ0ktQ8r3TPRY
	DNUcLhSwPevgjQDqf8=
X-Gm-Gg: AZFdTZf6jLwysLokzaJiVYYy3jSRbNzY3u7hdnLYHyyxj6mntZ7S8Qn1ZiN2is2zYVB
	3ETP6YYhuYXJ/4Sgp0pc+dhDtydlGBaqHZrpW6zsVCjgPSWk7/SM0kpb4sRnVxtcc2+8vNVfw9u
	932We4liW7JcvWOen15E25o2iFd/B6ZEYRR6HeQHbUJxD5aD0LdBvZwoydLdIjeFfFdpReJjOrL
	BsspSTjQ2C+7kRSiE0dMz/yMTgrJANhM+7pf2Afk2zukARrHHI1AqGvJK6+zAAe0IG4BysTxjf7
	njlJt5NCgB8+ewe2KZdXrG/QmANxsBNgbCBEo9K3TYLKnH/uoMM18oBo0ywrtRn1RE2wvMzkoNY
	V0sv3LvMWk/dHG1e5VjpWs20t7AwejATjvz1aSmcPuTxMOgrGtjX9Jju/4vSzoAOGCKZbMbNZsg
	ZwlLiKojmkyrakWiw2b2D/hVuzL7PrMV6f2MON9DL/PMxGEKfeqH4=
X-Received: by 2002:a17:90b:588b:b0:3bb:97b9:9829 with SMTP id 98e67ed59e1d1-3bbbb482f97mr3031519a91.18.1798020782633;
        Wed, 23 Dec 2026 02:13:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9c9340f6bsm7284413a91.3.2026.12.23.02.13.02
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:13:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd65070d3feso1156135a12.0
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798020781; x=1798625581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AWHfbIH1JoQaoM0WmqNrXE5G+XzTBGM9iT3UTTemsqs=;
        b=dBNCqOrMwbgvx/9p5xQGoO57/fcStQ6fyiEj1Y+18ga9m1QZ2YHpzaB4zTTsT1Hsnz
         /3bFbq/IlN+aKUzCNGvtXfjMc+8hOiYX/uk/HXgdT6V0WraC6Btl/UtY/iOu46wYS0BW
         kBwf74bD5gx6AT9mhQVbDx5WL9ReiBDSSymKY=
X-Received: by 2002:a17:903:22d1:b0:2f7:6018:ce1c with SMTP id d9443c01a7336-2f7658899e9mr43467555ad.12.1798020781099;
        Wed, 23 Dec 2026 02:13:01 -0800 (PST)
X-Received: by 2002:a17:903:22d1:b0:2f7:6018:ce1c with SMTP id d9443c01a7336-2f7658899e9mr43467375ad.12.1798020780492;
        Wed, 23 Dec 2026 02:13:00 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm18166995ad.32.2026.12.23.02.12.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:59 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 12/12] scsi: megaraid_sas: validate host_device_list count before use as loop bound
Date: Wed, 23 Dec 2026 23:52:16 +0530
Message-ID: <20261223182216.16251-13-sweeti.vandure@broadcom.com>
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

The host-device-list rescan loop uses a firmware-written count value
directly as a loop bound without byte-swapping it or checking it
against the buffer's actual capacity, so an out-of-range value drives
the loop past the end of the allocated list.

Byte-swap the count and, if it exceeds the buffer's capacity, ignore
the device list but still run the PD and VD channel scans, which do
not depend on it. Read the count with READ_ONCE() and re-check it
against the index on each iteration, since the buffer is shared with
the device list query and can be refilled while the loop sleeps in
scsi_add_device().

Fixes: f6fe57310811 ("scsi: megaraid_sas: Add support for DEVICE_LIST DCMD in driver")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
Changes in v2:
 - Use dev_warn_ratelimited() for the invalid count message.
 - Read the count with READ_ONCE() and re-check it against the index
   on every iteration, as the buffer can be refilled while the loop
   sleeps in scsi_add_device().
 - On an invalid count, ignore only the device list instead of
   returning, so the PD and VD channel scans still run.

 drivers/scsi/megaraid/megaraid_sas_base.c | 26 ++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 50bf6e8b0ff2..524484ebb4e4 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -8920,6 +8920,7 @@ void megasas_add_remove_devices(struct megasas_instance *instance,
 	u16 pd_index = 0;
 	u16 ld_index = 0;
 	u16 channel = 0, id = 0;
+	u32 count;
 	struct Scsi_Host *host;
 	struct scsi_device *sdev1;
 	struct MR_HOST_DEVICE_LIST *targetid_list = NULL;
@@ -8929,7 +8930,30 @@ void megasas_add_remove_devices(struct megasas_instance *instance,
 
 	if (instance->enable_fw_dev_list) {
 		targetid_list = instance->host_device_list_buf;
-		for (i = 0; i < targetid_list->count; i++) {
+
+		/*
+		 * count is a firmware-written __le32 field in a DMA-coherent
+		 * buffer. Used raw as a loop bound it is never byte-swapped
+		 * and never checked against the buffer's actual capacity, so
+		 * a firmware-supplied out-of-range value drives the loop
+		 * below to read past host_device_list[].
+		 */
+		count = le32_to_cpu(READ_ONCE(targetid_list->count));
+		if (count > (MEGASAS_MAX_PD + MAX_LOGICAL_DRIVES_EXT)) {
+			dev_warn_ratelimited(&instance->pdev->dev,
+					     "Invalid host_device_list count %u; ignoring the device list\n",
+					     count);
+			count = 0;
+		}
+
+		for (i = 0; i < count; i++) {
+			/*
+			 * The buffer is shared with the device list query and
+			 * may be refilled while scsi_add_device() sleeps below;
+			 * never index past the count it currently holds.
+			 */
+			if (i >= le32_to_cpu(READ_ONCE(targetid_list->count)))
+				break;
 			targetid_entry = &targetid_list->host_device_list[i];
 			if (targetid_entry->flags.u.bits.is_sys_pd) {
 				channel = le16_to_cpu(targetid_entry->target_id) /
-- 
2.52.1

