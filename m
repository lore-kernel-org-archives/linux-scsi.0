Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020744;
	b=ip8qoUXYYDEs06eHTzmKF25Oesd7mhDhme8udew2oMGneQ6r+UWjpayPehBAow7QYQqV
	 PtJlvdHKdlqsQ+76NJ96YAPOcHURCgsCx9ymw4N3miThsTfz96lJVnyDw/XAugg9chqcb
	 Fh1+Pvt/QcbJ3yHIUZCbly1zkNNigH+4JGx1fpNhWdSC3FtRiYJcDZRjWoETzDgB+rvvt
	 aDCEx3O9IyirIHcF9+RtIBKvA+TmfMITuQfahbz2WEWi+liyG7sIrAFmnw4cgtgIiQgWO
	 t0Kfymv27KsGCXI6IYSvCbCQXdYoBVHOfFbqi5Fy2ALo9J96MCDN+IMKduVeQeo9k+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020744;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=+5LfaIJ8uB38doAtTsrPOtoNOaEFrhy2+4D5jF8YDow=;
	b=hDfXb3URU5o5jBZARC3jFwmLS14xcHO68kEWMT5yEipPbdcE+NHw8GdU4JKsj+tfaUgn
	 oM5i4k354dwMD1r9Thjrga5mKraM63i/XBJUrt0ZT+O8oBG1PzRREZzYvvRGlRWXdjgz0
	 MxWOXS2ZAOAWKDkho5+kkOcYdjRxNRGs6oxZAIzBhyOKF8/C/00iEtyWMm2iw3U62uaSq
	 pyUJd/4InsCuU0xHWyPwHaYztEDfi4T4hown+7wiuBi/6VpvzqMeWT9QLHNLKQJElum7N
	 /5YCjwSMxRmYkQnl6B2jUazltespmk+TPxqXMRnjeot8Nji8I+USn0NmED9vy4jvnBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Xp8yS3Zv;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB18F606A334
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 10:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB18F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Xp8yS3Zv
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8f22cb83019so885035b3a.0
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020743; x=1798625543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+5LfaIJ8uB38doAtTsrPOtoNOaEFrhy2+4D5jF8YDow=;
        b=NQDhMVSULpGZuM1FXRjh2vOXX+qYs60Inb9tBzdEapDBHIUA946ALHzVRs9UoHnmCR
         ME7oa8BOt84AMhQnh/eTTnJHEbqA7Q1RRSgvmBmE1LIhNllGIYvFa5ZVLptFj2314a9+
         QySH8vpnApwUi4cxzs5UOAZzmtc8b8uObnhBshObMURWg1sT7sPwzdmDt+MIcXwTYRyo
         tHzDobkw0udr7/EgERS1ZsIdNa+5dnXnrglRy3nza7dnGfQ6aGy+5E92jiCA+fH5f5mE
         GiI2rwXAzaCiTcRukC+kHWMIxqnvAhFxtsFQp9LuHYS7mZ1D7Vuj+z0H2jgZ2iDON1bn
         fdfQ==
X-Gm-Message-State: AB4q+uFw5/1YYCybJoFBpUzaf0OjG4hf5tfWTnn5ED93FwBAN2MgYW79
	wSWEo5vkL1i4ek1ybJ6iCazKxPTo4sgn2Q67FwkmF0YLS+fIFrP2ynN1wGHKAnyyKTfdIH0hZMV
	WIKCh4f/6SdGhKpt1wQUjjtU5yLiwLJF1CxtpeT8eHYaFtuyrOgZt5YStDbzCiTsmBg/ZEGMINJ
	EDyk8NPF9QkmfPW+lvFAFw6kATdGuXyhejFJ5voO6B/nTZlIlkSrXsU8KflUPyjiw2rj+VnjrQt
	439TgAaizmiMY2puu4=
X-Gm-Gg: AZFdTZcVG2tx0+HAk4BQG6YlB/Tk50uFsCimqPHzkRDjWCNl8nKfb1dQJV3jASHapxr
	LeC3+JE1wIv+q4rw4P/yOMudOz2Wtez9ybcjUbcWDuCmaZtoXdt6i7nxQat/BWcGbS3s4QsHSAn
	RNwtu3bU8ON6wnsv0TlPnvez3VNHYaM6xaoTx2nzgk8Jeg/sZh11XYNdLuxRdtw4ElifbZp8v07
	rSEcz6ZRZwYrgq7NP7GdPUSbgNxQNd8qwr/p4NLUuU0caq+Dvd16rOeMszF5G9Nwg4Um3i46EBZ
	W1bAuk5/Vf1/NlYN48/hqEQWG6eqQQCdrMRSwcQPYTpcNKcso/TJzXUMko6rufqHVhpWYjzHLnZ
	7gjh2mWPtK9mZDReIsISkbrmCDCuay7LRjO7FeG6EmSrFl8HmsAsDphQEQesOJ3rT6DILRA3Ik6
	uF3rUakrNBDktg/x4sbiTzqkyCSnKkDjgcjr+DvkiygKoYZocLABQ=
X-Received: by 2002:a05:6a00:390e:b0:8f2:29ca:aba with SMTP id d2e1a72fcca58-8f274d70720mr4291890b3a.23.1798020743232;
        Wed, 23 Dec 2026 02:12:23 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id d2e1a72fcca58-8f2460a31adsm285346b3a.2.2026.12.23.02.12.22
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:12:23 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f17334f36fso16555665ad.3
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798020741; x=1798625541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+5LfaIJ8uB38doAtTsrPOtoNOaEFrhy2+4D5jF8YDow=;
        b=Xp8yS3Zvq67i56LKOjrB2VHcpZUkFnQVDnvc5M/U+d4mkImO4Ftb3gPcUy4uaFxCt/
         9pun6YOKt3ncqMisk8CwdVclPE/UKEfvHjyuZK2oU9m3whCpgjdszfYhwsc84X5xMQFl
         Q3vxpjn2oGI7nvly3k9w4jj5BEmF92HqVR5Qg=
X-Received: by 2002:a17:902:cec8:b0:2e2:d834:a40f with SMTP id d9443c01a7336-2f771d43c5emr44191325ad.9.1798020741121;
        Wed, 23 Dec 2026 02:12:21 -0800 (PST)
X-Received: by 2002:a17:902:cec8:b0:2e2:d834:a40f with SMTP id d9443c01a7336-2f771d43c5emr44191055ad.9.1798020740500;
        Wed, 23 Dec 2026 02:12:20 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm18166995ad.32.2026.12.23.02.12.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:20 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 03/12] scsi: megaraid_sas: free IOCTL SGE buffers using the saved DMA handle
Date: Wed, 23 Dec 2026 23:52:07 +0530
Message-ID: <20261223182216.16251-4-sweeti.vandure@broadcom.com>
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

The IOCTL SGE buffers are freed using the length and DMA address read
back from the command frame, which firmware can still write to at that
point, so a mismatched free is possible.

Save the DMA handle when the buffer is allocated and use that to free
it instead.

Fixes: c4a3e0a529ab ("[SCSI] MegaRAID SAS RAID: new driver")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_base.c | 27 ++++++++++++++---------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 5b4671403500..b88ee4daef48 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -8275,6 +8275,7 @@ megasas_mgmt_fw_ioctl(struct megasas_instance *instance,
 	struct megasas_sge32 *kern_sge32 = NULL;
 	struct megasas_cmd *cmd;
 	void *kbuff_arr[MAX_IOCTL_SGE];
+	dma_addr_t buf_handle_arr[MAX_IOCTL_SGE];
 	dma_addr_t buf_handle = 0;
 	int error = 0, i;
 	void *sense = NULL;
@@ -8285,6 +8286,7 @@ megasas_mgmt_fw_ioctl(struct megasas_instance *instance,
 	u32 sge_sz, sge_bytes;
 
 	memset(kbuff_arr, 0, sizeof(kbuff_arr));
+	memset(buf_handle_arr, 0, sizeof(buf_handle_arr));
 
 	if (ioc->sge_count > MAX_IOCTL_SGE) {
 		dev_printk(KERN_DEBUG, &instance->pdev->dev, "SGE count [%d] >  max limit [%d]\n",
@@ -8401,6 +8403,7 @@ megasas_mgmt_fw_ioctl(struct megasas_instance *instance,
 			error = -ENOMEM;
 			goto out;
 		}
+		buf_handle_arr[i] = buf_handle;
 
 		/*
 		 * We don't change the dma_coherent_mask, so
@@ -8523,16 +8526,20 @@ megasas_mgmt_fw_ioctl(struct megasas_instance *instance,
 
 	for (i = 0; i < ioc->sge_count; i++) {
 		if (kbuff_arr[i]) {
-			if (instance->consistent_mask_64bit)
-				dma_free_coherent(&instance->pdev->dev,
-					le32_to_cpu(kern_sge64[i].length),
-					kbuff_arr[i],
-					le64_to_cpu(kern_sge64[i].phys_addr));
-			else
-				dma_free_coherent(&instance->pdev->dev,
-					le32_to_cpu(kern_sge32[i].length),
-					kbuff_arr[i],
-					le32_to_cpu(kern_sge32[i].phys_addr));
+			/*
+			 * Free using the size/handle this function itself
+			 * requested from dma_alloc_coherent(), not by
+			 * re-reading kern_sge{32,64}[i] out of cmd->frame.
+			 * cmd->frame is device-writable DMA-coherent memory;
+			 * firmware may have altered the length/phys_addr
+			 * fields by completion time, and dma_free_coherent()
+			 * must be called with the exact (size, dma_handle)
+			 * pair returned by the matching dma_alloc_coherent().
+			 */
+			dma_free_coherent(&instance->pdev->dev,
+					  ioc->sgl[i].iov_len,
+					  kbuff_arr[i],
+					  buf_handle_arr[i]);
 			kbuff_arr[i] = NULL;
 		}
 	}
-- 
2.52.1

