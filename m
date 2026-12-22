Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874025;
	b=QytZ4Z3YAhlIAMU1CMuw+9+jl79+1yG8+CRJfM7m1msgPymMKKRhHJU1G+eTRZXr8i1A
	 8GL+5PNXpTHylWPY31L4Q6IRoNvqAZUeC9EKahiLcQqh+8I4tBR3fIBidN8dOmt7oc4SI
	 RRy8EzvG5AX9uBoyhl7IBI1UV013p5U1Lr8UQcN+YjRrJ6F0hh+QEIMBYqHAhrU2V9Co8
	 GANAtq1HLymweFfN/HImkeIaSfqXHk+5XPd1Ce3Kp7yEQF7qpjs1Zgr+oCG/E9TjyQ2Ia
	 T2zA+0Bhnj/4xo+VQf0PCRxTjL0lCuh/f8q2WUkSDudQJgEilJRXyJ34/716FhiluTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874025;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=ZevwR5MNddz+ZCj24QVX3IfRdccr+laXImmsAHGJAEQ=;
	b=WJw+9X4miTJIY6zFL0bNu/mPizyqvsJjk1G4e9rj3XUCFc9gy+19HgLmv6HTmsghXQNP
	 yqwTI7B6ZGI51c9ixHuYbACS9xLtnx8APD3/1wN6r+y3Z2fI2N4dZMqQqv9baMHFRqEU0
	 C4goqBHHtPzo2eVQ1DsL59OtZVaisQoh+wimTFgxC1rtaISj+XgZiQshOQutkN7PL6z8c
	 kI92gcpA+JRZ3h4b92RTVUOJ8ZZeg6tUMs3n5fcFbU+t4uvs0r1PezTKLQR7M4+5XcJdY
	 fW4GQCNokD9ymaZTnqlY/n/krHtqO8z0QS0Z62glcEugcU3gOyiBSycmXXm6Y4D58YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BwvET7m7;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99CFA608DABB
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 17:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99CFA608DABB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BwvET7m7
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8f2417f38baso1874718b3a.0
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:27:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874024; x=1798478824;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZevwR5MNddz+ZCj24QVX3IfRdccr+laXImmsAHGJAEQ=;
        b=BEk8swhvaWa8H2OosGtQmI4AXt+aYjw5qE0zdnRmntYm38bvLC3japsn9M+DYZljXp
         TtK+FVFoo/hiQNlr/cv+xHfNiwtFkUzSnGOo2vmn4dAqEktzXqPVQgNzbm91tydBuyeY
         wfLjpq+K9L1Sdq2ssf9EfsBGt3lzkprFedog8OyKpVd3z4AIZIW/6hNZxSya90SF6eo4
         DVoi3iOKN63gRhN012y8J2MAVCj3P+IlbV1q60uY9eRpcJXeTspHsWNEXAhpA48hLUl+
         xWPwmZM4W8NMmMtbQGDpvpY7cRCiSTjxl8g2cpv2CpVwGjuREhZh8V2XJOi3BFCikZc5
         wEZA==
X-Gm-Message-State: AB4q+uGRV52UCYA4KPL/n+6xc9H0KGxs7y9j3RtHtrklWyVVeqG4pRd+
	oS2/JzZOM5/8XNZu6NA0ErNas0jOaSb4sFK9b5ohIoFYIY336Jkouus8b7yV70vUaLVnSbpUspE
	xxETjDk8A2DFG40x4ScjRVxLFrIgsVRe8UjlhYHkrMhWJZoQ/fXeAKCIdkaJxp5i+DxlRPzK7DR
	+9URqT2qWxtt46XyMXBoW3cEI1DmrS4YH/3nB9EM1gVr+qPz1G8yHuq/WX3mBcw/dr5xsopTBon
	UDnmJhlbm+DBRqoxHw=
X-Gm-Gg: AZFdTZfmWE0oBsEzpVtsuVmgjhJcdfGHThCgc/J3JecMVf3FS/amGkVA/qEz8ZpUYxv
	70LRvuEtsFSK4O74FWKmsdIQZZeZxvr5MHlrmCRNJPaHafz7F5ZRNnncYTyJIdyky2rHOa3z0/3
	g4kDtfbjLRez214A0xKqJoTk0DxOsiLL01hZNtMMAYVoqftWtVHJxoQZas35MwJHIjjEiqe8CJW
	XQUZtFgiyFiCuWTqojI0nq2TmCrVUbpBQ61iMSuLpp3gHOKmu0Aql4RXhclHvzWVKULSYPjwPB0
	2m4nTNv7CeTJa1mPBHlgxHtbhzpzu25em0PGX9Njv9QPFg4r3/mvWP5g25/VvUO7BH1ToxA7vPg
	WkPxw3bHoTDEjZswTtkPo4YjC5hPS1rjDtNEjDPcjLQQQhpfWn31FlSO2eUS3klOzn2uLk+I2mc
	q0h0jkKlWmmNI/8LzOGWIg3lmnNfGFCJEQa67ZyH9Zo6Gr11uI8Sk=
X-Received: by 2002:a17:90b:4990:b0:3bb:7744:67d2 with SMTP id 98e67ed59e1d1-3bb774467ffmr4000890a91.54.1797874023992;
        Mon, 21 Dec 2026 09:27:03 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b511b522sm5121001a91.6.2026.12.21.09.27.03
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:27:03 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso6294190eec.1
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797874022; x=1798478822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZevwR5MNddz+ZCj24QVX3IfRdccr+laXImmsAHGJAEQ=;
        b=BwvET7m7XK0poRDroBsl1Tw+WzDi8smbhUJ67Hjn6QEl2OXDP5LvmtP9iqvmQBSxn7
         Wh8xmW327eL4zHAovNvKAZaOEYFQf0oopDHOHOuy9AzQSJ83Hihu6I2ZhpWzPc+E+e7x
         5i3jsE8m83Bq+QjDCOEQDV7k8j5dZfPsCK8jA=
X-Received: by 2002:a05:7023:c9e2:10b0:1ba:9ee4:112b with SMTP id a92af1059eb24-1c14ef97258mr7795705c88.17.1797874022002;
        Mon, 21 Dec 2026 09:27:02 -0800 (PST)
X-Received: by 2002:a05:7023:c9e2:10b0:1ba:9ee4:112b with SMTP id a92af1059eb24-1c14ef97258mr7795645c88.17.1797874021199;
        Mon, 21 Dec 2026 09:27:01 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.26.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:27:00 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 10/12] scsi: megaraid_sas: fix DMA/memory resource leak on probe failure path
Date: Tue, 22 Dec 2026 07:04:58 +0530
Message-ID: <20261222013500.1464892-11-sweeti.vandure@broadcom.com>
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

Memory allocated during probe is not freed if a later probe step
fails, and the PCI driver data is left pointing at the freed instance
on that path.

Free the memory on the failure path and clear the driver data.

Fixes: 9c915a8c99bc ("[SCSI] megaraid_sas: Add 9565/9285 specific code")
Fixes: 229fe47cd046 ("[SCSI] megaraid_sas: Add Dell PowerEdge VRTX SR-IOV VF support")
Fixes: fdd84e2514b0 ("scsi: megaraid_sas: SAS3.5 Generic Megaraid Controllers Stream Detection and IO Coalescing")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_base.c | 144 +++++++++++++---------
 1 file changed, 84 insertions(+), 60 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index aed9f5446544..8499cc131387 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -7491,6 +7491,85 @@ static inline void megasas_init_ctrl_params(struct megasas_instance *instance)
 		INIT_WORK(&instance->work_init, process_fw_state_change_wq);
 }
 
+/**
+ * megasas_free_adapter_dma_resources - Free DMA/driver memory allocated
+ *	after a successful megasas_init_fw(). Shared by the
+ *	megasas_probe_one() failure path and megasas_detach_one() so both
+ *	free the same set of resources.
+ * @instance:		Adapter soft state
+ * @pdev:		PCI device structure
+ * @release_bar_cmds:	true: also call megasas_release_{fusion,mfi}()
+ *			false: caller already released the BAR-mapped
+ *			queues/commands itself
+ */
+static void megasas_free_adapter_dma_resources(struct megasas_instance *instance,
+					       struct pci_dev *pdev,
+						 bool release_bar_cmds)
+{
+	struct fusion_context *fusion = instance->ctrl_context;
+	size_t pd_seq_map_sz;
+	int i;
+
+	if (instance->adapter_type >= VENTURA_SERIES) {
+		for (i = 0; i < MAX_LOGICAL_DRIVES_EXT; ++i)
+			kfree(fusion->stream_detect_by_ld[i]);
+		kfree(fusion->stream_detect_by_ld);
+		fusion->stream_detect_by_ld = NULL;
+	}
+
+	if (instance->adapter_type != MFI_SERIES) {
+		if (release_bar_cmds)
+			megasas_release_fusion(instance);
+		pd_seq_map_sz =
+			struct_size_t(struct MR_PD_CFG_SEQ_NUM_SYNC,
+				      seq, MAX_PHYSICAL_DEVICES);
+		for (i = 0; i < 2 ; i++) {
+			if (fusion->ld_map[i])
+				dma_free_coherent(&instance->pdev->dev,
+						  fusion->max_map_sz,
+						  fusion->ld_map[i],
+						  fusion->ld_map_phys[i]);
+			if (fusion->ld_drv_map[i]) {
+				if (is_vmalloc_addr(fusion->ld_drv_map[i]))
+					vfree(fusion->ld_drv_map[i]);
+				else
+					free_pages((ulong)fusion->ld_drv_map[i],
+						   fusion->drv_map_pages);
+			}
+
+			if (fusion->pd_seq_sync[i])
+				dma_free_coherent(&instance->pdev->dev,
+						  pd_seq_map_sz,
+					fusion->pd_seq_sync[i],
+					fusion->pd_seq_phys[i]);
+		}
+	} else {
+		if (release_bar_cmds)
+			megasas_release_mfi(instance);
+	}
+
+	if (instance->vf_affiliation)
+		dma_free_coherent(&pdev->dev, (MAX_LOGICAL_DRIVES + 1) *
+				    sizeof(struct MR_LD_VF_AFFILIATION),
+				    instance->vf_affiliation,
+				    instance->vf_affiliation_h);
+
+	if (instance->vf_affiliation_111)
+		dma_free_coherent(&pdev->dev,
+				  sizeof(struct MR_LD_VF_AFFILIATION_111),
+				    instance->vf_affiliation_111,
+				    instance->vf_affiliation_111_h);
+
+	if (instance->hb_host_mem)
+		dma_free_coherent(&pdev->dev, sizeof(struct MR_CTRL_HB_HOST_MEM),
+				  instance->hb_host_mem,
+				    instance->hb_host_mem_h);
+
+	megasas_free_ctrl_dma_buffers(instance);
+
+	megasas_free_ctrl_mem(instance);
+}
+
 /**
  * megasas_probe_one -	PCI hotplug entry point
  * @pdev:		PCI device structure
@@ -7666,7 +7745,11 @@ static int megasas_probe_one(struct pci_dev *pdev,
 
 	if (instance->adapter_type != MFI_SERIES)
 		megasas_fusion_stop_watchdog(instance);
+
+	megasas_free_adapter_dma_resources(instance, pdev, false);
+
 fail_init_mfi:
+	pci_set_drvdata(pdev, NULL);
 	scsi_host_put(host);
 fail_alloc_instance:
 	pci_disable_device(pdev);
@@ -8006,8 +8089,6 @@ static void megasas_detach_one(struct pci_dev *pdev)
 	int i;
 	struct Scsi_Host *host;
 	struct megasas_instance *instance;
-	struct fusion_context *fusion;
-	size_t pd_seq_map_sz;
 
 	instance = pci_get_drvdata(pdev);
 
@@ -8015,7 +8096,6 @@ static void megasas_detach_one(struct pci_dev *pdev)
 		return;
 
 	host = instance->host;
-	fusion = instance->ctrl_context;
 
 	/* Shutdown SR-IOV heartbeat timer */
 	if (instance->requestorId && !instance->skip_heartbeat_timer_del)
@@ -8084,63 +8164,7 @@ static void megasas_detach_one(struct pci_dev *pdev)
 	 */
 	megasas_destroy_debugfs(instance);
 
-	if (instance->adapter_type >= VENTURA_SERIES) {
-		for (i = 0; i < MAX_LOGICAL_DRIVES_EXT; ++i)
-			kfree(fusion->stream_detect_by_ld[i]);
-		kfree(fusion->stream_detect_by_ld);
-		fusion->stream_detect_by_ld = NULL;
-	}
-
-
-	if (instance->adapter_type != MFI_SERIES) {
-		megasas_release_fusion(instance);
-		pd_seq_map_sz =
-			struct_size_t(struct MR_PD_CFG_SEQ_NUM_SYNC,
-				      seq, MAX_PHYSICAL_DEVICES);
-		for (i = 0; i < 2 ; i++) {
-			if (fusion->ld_map[i])
-				dma_free_coherent(&instance->pdev->dev,
-						  fusion->max_map_sz,
-						  fusion->ld_map[i],
-						  fusion->ld_map_phys[i]);
-			if (fusion->ld_drv_map[i]) {
-				if (is_vmalloc_addr(fusion->ld_drv_map[i]))
-					vfree(fusion->ld_drv_map[i]);
-				else
-					free_pages((ulong)fusion->ld_drv_map[i],
-						   fusion->drv_map_pages);
-			}
-
-			if (fusion->pd_seq_sync[i])
-				dma_free_coherent(&instance->pdev->dev,
-					pd_seq_map_sz,
-					fusion->pd_seq_sync[i],
-					fusion->pd_seq_phys[i]);
-		}
-	} else {
-		megasas_release_mfi(instance);
-	}
-
-	if (instance->vf_affiliation)
-		dma_free_coherent(&pdev->dev, (MAX_LOGICAL_DRIVES + 1) *
-				    sizeof(struct MR_LD_VF_AFFILIATION),
-				    instance->vf_affiliation,
-				    instance->vf_affiliation_h);
-
-	if (instance->vf_affiliation_111)
-		dma_free_coherent(&pdev->dev,
-				    sizeof(struct MR_LD_VF_AFFILIATION_111),
-				    instance->vf_affiliation_111,
-				    instance->vf_affiliation_111_h);
-
-	if (instance->hb_host_mem)
-		dma_free_coherent(&pdev->dev, sizeof(struct MR_CTRL_HB_HOST_MEM),
-				    instance->hb_host_mem,
-				    instance->hb_host_mem_h);
-
-	megasas_free_ctrl_dma_buffers(instance);
-
-	megasas_free_ctrl_mem(instance);
+	megasas_free_adapter_dma_resources(instance, pdev, true);
 
 	scsi_host_put(host);
 
