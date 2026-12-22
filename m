Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873987;
	b=ztpZvZg7ZCa3plI1ao5XNVJ4kssAQdurQ3aGOjimoB6DqQGLEnr9vYAY+rsqkH9sC5IH
	 thNUjZjxq/FVKLTmmf3upQAV6ThTHC0+FNQLhp00mK2tpaBFWa4tQnjN0VM3/dYh9hoQP
	 94ena4EXrkv873Ce5eBNY8pAjeLw8+nv0nnTqR1C+am1lZDX7ZVR8Gkt1/ztSR/eEQjCR
	 KE1AGWW46bOpTBjWgDcKc7N/yMM0Wdo/8GI3xyqI3Zm1C2Eve5n8qD8UDj4l23nPAi5QU
	 Szn9o6D2zwCmZNWssdlLdAqi8EpVOoiRMrnf1F6o3sSNSlBklZZLXdzj7zoUhQ45dxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873987;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=rwUfEFMWrHhF3EZmrOZ1XeT9Qc3foiWr/niZvL8PMRw=;
	b=1JntWLcLN+3pOWfvgP2W7kTyPCc18Q1fDsxsYz20wHbWPjcuvrhLuyIUwwmYo4SmhULZ
	 gyp2xVE5FPHjZJBfn1+o3fp7xnF5M3jQmu7D0xoae2y+fMVSaaAGRoWh1WJgB2Ee3Q08+
	 tHo2+AmU/7azmY852iooetrgWnsCurOWsb3WBA22wRNcsjhgPN/cT/JBHPE2wvI+48Ce8
	 EGJTe/t1oy96NJdDBixAPspe53iBy246ZrbpGg4mGEe7vY5c9gDDqhB845AYMrR1FskOV
	 dYb1vzoR+gwfaTz3fzAQzTQA9tMne2hv/GanZz3bn+/6t1FopgZxrXkn2TlyqBuOPXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=W7qGcEQO;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3967606AF24
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 17:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3967606AF24
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=W7qGcEQO
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3bba3afdf60so337094a91.0
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:26:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873986; x=1798478786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rwUfEFMWrHhF3EZmrOZ1XeT9Qc3foiWr/niZvL8PMRw=;
        b=r49TJ9OnRQy8ujwFAj/Kv5lALnTV7kHe4VUww8AxOD2hZ7o7f45PI9OYRQ/b11kKJh
         2laCqM38WRpziMWci/iu5R5APGd3YsvXxmoqaBq2EZCF8OMhnFCxmx3EzcGNMDiu/WaP
         alqhUDr5MYbZeSabuI8DFfGDk0hOCIzQlxzLJS2Ne3VaUwfd1dxpX07yoOEq8SxbqiM1
         L7q9p4v7q/WN6b5O7utMH+lMw6RV0MAXLk2JJ++rPnb2gSnID5VmN29OifaL7X2DIQOA
         qomfEUkec/YXShRNVpvysZLOPL3TDVsEOO+q/JIEZ2k43gH7fujHphnR23ExGcFkYTwo
         etxQ==
X-Gm-Message-State: AB4q+uHSXwV0dQpZQoJC/eu9qjfsf5fcmr3FFcpAo6Mc7IysnnL0ktDO
	eRePeQ+N5ZoKoQc1ixtrurXvnO+zcHS2vtG2dz319Xu2BGd7l2MMH96Bhsp36HJtfkq3NjFG0gV
	WldUxJxteuNJR0a3hedZgZ5BpYkjqtMFp4T249OVz5nf28dHTWt3+mUENefiVu/26ZuHmhgGkxy
	C440HjF/9wzumqqLV031eln8n+DMDAUNVrj1ZoaQ7eJ+mMDUIlEGd06kVe2PIRZmvDtEkfAXOZC
	uYxLQB8/KFvKfgfDhY=
X-Gm-Gg: AZFdTZccWwZ4LnkeV9fdjqZeuOJkCLfksMPKAVLJ/t8Wc4Y/cbNE87t3HR/T7BXZUup
	rT9E10Lx9tFahd2K9GWRPg5cM3oitLG9qReBhk7LLVCi39FXdQRgHRo4m8xjWqyh4tbP/bfb0r8
	uBOovLlVYCvtjLNSqLPy7fjOtTCWY9qnBuxQi4TdSx9rMP6dH6tYFBYvf0XUTpGhPZKrgoE20GU
	zqW5nYC0wRKpqlj/EDMB5AwHAK5qUIZjKi8oyNvZnQGm99LgwhFiZMepWMQQ9TXuGsJ3vm1EJU1
	EZeebTQnN4+u41SgpWjjFr5N7FsEqo8w6p63jPU/+bFNlyu5GuNuiqek+d2z6E50ecgWdCuh4pF
	k19tli4tExpagHXuHNSQHpIhixLhOa5wpT58e/Acvr4tmtx/WghkALZTe88Az3GrVehgT6i7CLn
	rPhDLWPuQC2Edkj01+F0A54oIY6+yarFHMtWMVzLWnq0WSMiv44vY=
X-Received: by 2002:a17:90b:5348:b0:3ba:58f3:531d with SMTP id 98e67ed59e1d1-3ba58f3537cmr4319135a91.43.1797873986014;
        Mon, 21 Dec 2026 09:26:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b0910d3bsm5269587a91.2.2026.12.21.09.26.25
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:26:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1c68ac7feddso3457893c88.0
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:26:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797873984; x=1798478784; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rwUfEFMWrHhF3EZmrOZ1XeT9Qc3foiWr/niZvL8PMRw=;
        b=W7qGcEQOUkZmxlHDjqbOI+xkL2s7rw9f9AiU+KlJWyDaJ5coLB4lPoMjKsfhz3mQGT
         nCDTo/h92L/nZ/zr/gNcG11YbR76KduaXvWn+LO9897jyeIJRJAmxf/fiw8XxfPdHSWv
         KJJ18PUzdf5wfa+x4Pj+VyBoofWgTTl630oDc=
X-Received: by 2002:a05:7022:b054:10b0:1b5:d170:5ac2 with SMTP id a92af1059eb24-1c14f183ademr8664744c88.15.1797873983986;
        Mon, 21 Dec 2026 09:26:23 -0800 (PST)
X-Received: by 2002:a05:7022:b054:10b0:1b5:d170:5ac2 with SMTP id a92af1059eb24-1c14f183ademr8664687c88.15.1797873983208;
        Mon, 21 Dec 2026 09:26:23 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.26.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:26:22 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 03/12] scsi: megaraid_sas: free IOCTL SGE buffers using the saved DMA handle
Date: Tue, 22 Dec 2026 07:04:51 +0530
Message-ID: <20261222013500.1464892-4-sweeti.vandure@broadcom.com>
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
index ed5c58d33e05..78428929db23 100644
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
@@ -8398,6 +8400,7 @@ megasas_mgmt_fw_ioctl(struct megasas_instance *instance,
 			error = -ENOMEM;
 			goto out;
 		}
+		buf_handle_arr[i] = buf_handle;
 
 		/*
 		 * We don't change the dma_coherent_mask, so
@@ -8520,16 +8523,20 @@ megasas_mgmt_fw_ioctl(struct megasas_instance *instance,
 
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
