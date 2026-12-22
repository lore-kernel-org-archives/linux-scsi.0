Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874034;
	b=WZzyf0+l7NajaB3rRk0nFa/pwYuTInXioKKhetYexp1XE7Fwq7HfRU/dzHWj4JlaRY6D
	 Gain3/vGhhSibKZDjwDns5l6iE9oAgBtA8gNf32pe05p3LCFupnXcyKsXsYLvKdBv0gOp
	 kWSgfFBgEsublJ1ESti5PJmF71zBjfA87HW2K+9qsiI7u2onDQ71lbOXfpLNz191ABA7p
	 hU5G/U4wilUS4KhyokvN0J6OCo4feR3ddV5U580G2Iy1hj4ksMV2JtXtfJbnb6+Fk76Yx
	 sBygI0wbhq8rgiVzFN2xDZvkiTbzBVVNdZTHturze4Vva35LqLFQ5vp9RZlB7e9IuuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874034;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=OsJCy685KVwp+HcV2HNhR4USKkT8P6MDXqPDk2LZbH4=;
	b=PhzS+9nCZ/0fz5F3jC59VUdETBY4h3jgjajo9MOfl9SybKbf+w0vwlHSFi/h1JzMzEfn
	 VvDlClGg8B0/roQUBK+maa5VXOuwrqHgvom8B+AfMYNF5W6sIDrN3JL/nDr0+zRMd9FFd
	 T6guEa+bw0HKQp5HPmyAgVadMRIZYI+yg1ct9xRGV5wDtaAt8BwtMjBFA28bVWEHxEchC
	 XzVOKMM77RPPNePEtLp3bHMzC8h0GisUXqn2OAu4EnHJtTaca+qmDiejxHDgTFlxdpJdr
	 ZjYglxigq+owLHPdU+QKkybPameasryzi36HQ91908RLQwVyOkMv3K/oNXk3fKd5ieg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UEOcbC+k;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D314608ECAA
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 17:27:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D314608ECAA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UEOcbC+k
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-38a456f1491so13619940eec.1
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:27:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874033; x=1798478833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OsJCy685KVwp+HcV2HNhR4USKkT8P6MDXqPDk2LZbH4=;
        b=AnO2RyBylQ8D/NDJOb05QxUaRLQrpreihvKCJJOh5Mknw40imijKNC85uiIpkBxumR
         dMCOEU7asDf3Cw2strmJweJLp+Z0hB1nmmDW6tA8UoccKLgZT3vnvS4XWZ6EDulgdK+l
         40Gc9j/RMm2QA0+/CO+dAElIaFjTcfpzaksfFGlv9G8B/bJvDdll1xAfguSxWa5WyKR1
         OX5iOxABlHumZHYCxRlbS5KYE9yOjbQoKJW6IIi7W2LF11skr7ugdxanyaLkgZHP8fV5
         34181oyk+7KrpOgb/0XSl15bTn6jHfhUHYnt9NEqgIgrnI+nR2/jmBK0Gas+X94i5+dd
         UbCw==
X-Gm-Message-State: AB4q+uGvl2671nUOD5HMLEj2vaceW5YQjgu5goi5ttQIDy7ylisxaol/
	wD2ChxArz4FQ2uExzXaOMljSAcFdTxzpgFdG3dcBXpE2UsdenLwdJWE66oBlk3yig8wiT6JHsCX
	Ot8Rd6JXp69/i/yFNLrjY9IbIuYyWC7qj9BdXg7EuQ0ybXbZRdBD1Kixm3QPgF3VOwRACgvhUSk
	m74mmyRKeuAk4lA5rOMqR2tFHoMiIHrXR46MOazedy4OLoAaxUn6ZgftNOv8gmJj4pI8IxDUfcB
	Sg9HQ1O0+Q11WFX//0=
X-Gm-Gg: AZFdTZd2nsIhbmcmYUlddlqZnk4GS8GxTWxkrhH+8ghpHr2WyEXUh1BU2UB/s5mTkNA
	ecZ3Fj0piNsM6rD/6W9pBg0sICn41dTfWMGXoaP9JFZwlXDmnKAYM/E/ecilHO5/HK3nmuuvQAz
	z/SlBAixQwsjSEBdUM+ILlecid9ejW2kEfDBbWXl/ciWGvDihY7u/c8vRXtP2Nt8ghv8PZbLbUY
	/+LDZQRFY/7IXeSZk9I8Uziq7opipYvsflkbN+flouU4t73IXpDNdNXv21DTRmoPHXmy3KoF9XM
	y4RiFEZQWtn3mP+lZFQpRpQw0J51NF4RAoNPNOSIXXh1OMUJEUUlglIYQ6b7UWnsqzLvzwL6CNC
	3nxKWAS2tt+QVTf8Hwhjs5qZ1VCHi9ypLzu8nIMwQKR5+eOmr4cbNDtK6NTv8fthw6zHPlMcIRu
	TA5JCxjiOR9SVs43+vqvszT5KbmfoYWyhbG/qJO647UXO1Wt/QEJU=
X-Received: by 2002:a05:7301:2f8a:b0:38a:91d3:1ccd with SMTP id 5a478bee46e88-38a9a019824mr12205184eec.5.1797874033151;
        Mon, 21 Dec 2026 09:27:13 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a9a37de29sm376289eec.22.2026.12.21.09.27.12
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:27:13 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1c68ac7feddso3459762c88.0
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797874031; x=1798478831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OsJCy685KVwp+HcV2HNhR4USKkT8P6MDXqPDk2LZbH4=;
        b=UEOcbC+kt4tXCKo8UhBB8vjtO2kIL8jjL9AdpGEeo2HovgMRqODcxApChwhUgdEmp4
         6q57sT8C/yjFEFVVT17I8nwfazMW//cODDbyD0iPI9aEp2FW5s7xaoRtaWYLvzjZ0S3/
         1qCMRmMQPCRICFoGpkulmDiA8CVHisEaghvUY=
X-Received: by 2002:a05:701a:8149:10b0:1b5:ff03:a5d6 with SMTP id a92af1059eb24-1c143d2edc0mr7561993c88.0.1797874031222;
        Mon, 21 Dec 2026 09:27:11 -0800 (PST)
X-Received: by 2002:a05:701a:8149:10b0:1b5:ff03:a5d6 with SMTP id a92af1059eb24-1c143d2edc0mr7561951c88.0.1797874030477;
        Mon, 21 Dec 2026 09:27:10 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.27.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:27:09 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 12/12] scsi: megaraid_sas: validate host_device_list count before use as loop bound
Date: Tue, 22 Dec 2026 07:05:00 +0530
Message-ID: <20261222013500.1464892-13-sweeti.vandure@broadcom.com>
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

The host-device-list rescan loop uses a firmware-written count value
directly as a loop bound without byte-swapping it or checking it
against the buffer's actual capacity, so an out-of-range value drives
the loop past the end of the allocated list.

Byte-swap the count and reject the rescan if it exceeds the buffer's
capacity.

Fixes: f6fe57310811 ("scsi: megaraid_sas: Add support for DEVICE_LIST DCMD in driver")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_base.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 8499cc131387..2768395b88a6 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -8905,6 +8905,7 @@ void megasas_add_remove_devices(struct megasas_instance *instance,
 	u16 pd_index = 0;
 	u16 ld_index = 0;
 	u16 channel = 0, id = 0;
+	u32 count;
 	struct Scsi_Host *host;
 	struct scsi_device *sdev1;
 	struct MR_HOST_DEVICE_LIST *targetid_list = NULL;
@@ -8914,7 +8915,23 @@ void megasas_add_remove_devices(struct megasas_instance *instance,
 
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
+		count = le32_to_cpu(targetid_list->count);
+		if (count > (MEGASAS_MAX_PD + MAX_LOGICAL_DRIVES_EXT)) {
+			dev_warn(&instance->pdev->dev,
+				 "Invalid host_device_list count %u; skipping rescan\n",
+				 count);
+			return;
+		}
+
+		for (i = 0; i < count; i++) {
 			targetid_entry = &targetid_list->host_device_list[i];
 			if (targetid_entry->flags.u.bits.is_sys_pd) {
 				channel = le16_to_cpu(targetid_entry->target_id) /
