Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020775;
	b=qKkqz8Toro0dJIjPB4KGt3tAs4ZIneUPtI1DOuRUgL2BVyr7rimKXEZNU1XMtxoV/v/R
	 tBaEwnBLlv12fivINx5HIEUbKdQnaoIagjffXjI1yJDGm5fTAHJ2f6yP+re51wKc9oj0A
	 8F+i1qR/m2QvMg+Kp9KRq+fZ3S7St7JlbqU5Ifzttahn10ufpS3oIl+Xq8m+8uy1anJAl
	 9KJJEHSnhLb4mXnevV17/mSwRvxdUsrskvSHOvdIy4b/B7XCdsYz+pUWOTq6G5mk7BUla
	 0LvTjYUeVKKJR/SZt1Kz95zcruQYS7/rndSFHSkqEEhkDTvdoDDWdQdtuZ8Yx5FwkOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020775;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Eq/L5Il42EGUfrX7X+1Ku9q8NgXGYW1WG6W0aId/XXo=;
	b=rTF+KNj5fPqmjJQ4zRTw6kI/tyImNmxwCrSmGLauhrBI+MEqUN/ktJmGvR/hQOcu4DYc
	 y+Aww99EtQxTxhYcXulYxnpzHZ5mJBWqhKyTJO4BJ/paLd21TRBxyvr9lHfhFJxweJ9E/
	 s6vv/GlT+WadnObCpPX2ErU59in31iZJMXeMXMAM+uuRddQXK1ukG4prpieuwHL1140NP
	 tQv2tXWdG/xddJx688HghE37g2UZA6PlVkfyS8FAK0zim01U/k/UIAY3TtXbWdQuw1ObL
	 hKsRBZ7mk+7f3yNjeY82GLbjOL/shFzkSbJEHdLs1lXB4XkWXXkozFfo8clkf3W3BVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=F7k4QkYE;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22286606A333
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 10:12:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22286606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=F7k4QkYE
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so878891a91.0
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020774; x=1798625574;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eq/L5Il42EGUfrX7X+1Ku9q8NgXGYW1WG6W0aId/XXo=;
        b=mnY2qFUNwkC5qja/75h6Ui3mafBy7c/LCMb/fTyyk0aWLX7Rsv/W8u8+0xgUm4zFn7
         Y6TFjt3Xb4o3SREuLplksaYbbWlu0yhyjFkItgQbvzJNPiWFz6OE3XQEb0nbuA1vUZJy
         A9JREcJyk/N9ehmG19/8hLznlt+K+UGPP64mRLcx/ZWzCbg+c2OU/2Tbfjbu0ZZYl2Lr
         fA6L76g6F/3YVymU6YB3VRPEvQ2j/eRB41FXtlZBSYDY3DxhxmCEA7YFZFGuQNYFZpKM
         q93AnaJxntKTii/oxGmHoD8ogQnUZlQBr4Gqt7drwFJ3xyTCWjZE/uVG1bPh1gLlCMR8
         Ihlw==
X-Gm-Message-State: AB4q+uGH0T+bgitqxZzoXRpAN0yygNrQVn9/YZKu+7N4qpatDQfd4WO+
	pE7miAFIlKz3EwgsQUW/fvPxqPm/3vNWjWQEt6BLwak2xtbebMeGNQGaCzr7bgUptqOleQWDsfZ
	jXTG072vvZ2oLMA1N/3eRhZJEgVwTmX/3F9dsTLuy9kMwKJb5uK3ZTtfXCvoCpdfSniMFxBCHsS
	mLMEc0ioMeFw1z+lTdn+NXjiW3o2kOO6Da0Kdk+Gn9hITasXjNOMj4w1xx7bV6yGl/ZtS8BoXPY
	iMA2IJuDT76kXVY5V4=
X-Gm-Gg: AZFdTZeyIPVrl42BEgDpXrn8P0D/UjkIB3r7EMD7bUHUD6rQRViS0aRzOUteolFUpDF
	tG+qtkiXDfYkVNrRK3bhsbbFNEnDjQii0JnanrjcOEX3Em3lSAk3AZiLE0th5b/rDSfi/bt1rHT
	7YFcBGWUqv86KZYbRYlR7kgvt2DDQ4SZsJ2fWFfRfCh5xxU/sZd9EJj3hpeiv5OjQY81IWFfobX
	id3KzjE3jC4SB+UQfPGxSJnSIY5EIi/drBsDbztYV2/Jy/RpIW34kdfkU1PjlYCGmrHhhcSk4g8
	7FGWwPPKfGFYBLdr9YjKI+K1LO/mw6tWG5KnQ/IAe0Kj5NoOH2qp/X5XYqDcQye847I0KFbIdXw
	JrPKdnNQiVxAPkfjxPJyH2fHo/BoTmqBjbE+/RKXMTaEd4q/wF2gooSTqDCU/lOH9rN7sxJhBGO
	0SkoXRRSrAZ9srxbRPLKSFz5v5Z6m2xR7g6goVOd+PPKVhJSPp
X-Received: by 2002:a17:90b:4c07:b0:3b4:52b:4dd with SMTP id 98e67ed59e1d1-3bbbbbcbbdcmr4300358a91.65.1798020774386;
        Wed, 23 Dec 2026 02:12:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb79f28b78sm2658868a91.2.2026.12.23.02.12.53
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:12:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f7622d0c71so17184165ad.2
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798020772; x=1798625572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eq/L5Il42EGUfrX7X+1Ku9q8NgXGYW1WG6W0aId/XXo=;
        b=F7k4QkYEXNCq6KFduS1muoS8IALlR75+EpSvU6anRDBendoAuD/JHx/c5bZl/yM9tH
         E/O/caYCjTVKJDRwD1t9YKyX9ESvRYTFX4hBKNbn5WRz4uMTbD0yUd7VMAnkwqx2Ijg1
         ht+avsXhw7VolppyAY8mPNFFMNNGcc+0PCF1o=
X-Received: by 2002:a17:902:f789:b0:2ed:b7e4:f5b with SMTP id d9443c01a7336-2f7723344b1mr43042855ad.40.1798020772041;
        Wed, 23 Dec 2026 02:12:52 -0800 (PST)
X-Received: by 2002:a17:902:f789:b0:2ed:b7e4:f5b with SMTP id d9443c01a7336-2f7723344b1mr43042615ad.40.1798020771447;
        Wed, 23 Dec 2026 02:12:51 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm18166995ad.32.2026.12.23.02.12.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:51 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 10/12] scsi: megaraid_sas: fix DMA/memory resource leak on probe failure path
Date: Wed, 23 Dec 2026 23:52:14 +0530
Message-ID: <20261223182216.16251-11-sweeti.vandure@broadcom.com>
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

Memory allocated during probe is not freed if a later probe step
fails, and the PCI driver data is left pointing at the freed instance
on that path.

Free the memory on the failure path and clear the driver data. As
megasas_detach_one() does, stop the watchdog and shut the controller
down first, so firmware no longer uses the buffers when they are freed.

Fixes: 9c915a8c99bc ("[SCSI] megaraid_sas: Add 9565/9285 specific code")
Fixes: 229fe47cd046 ("[SCSI] megaraid_sas: Add Dell PowerEdge VRTX SR-IOV VF support")
Fixes: fdd84e2514b0 ("scsi: megaraid_sas: SAS3.5 Generic Megaraid Controllers Stream Detection and IO Coalescing")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
Changes in v2:
 - Stop the watchdog and shut the controller down, as detach does,
   before freeing the DMA buffers on the probe failure path.

 drivers/scsi/megaraid/megaraid_sas_base.c | 162 +++++++++++++---------
 1 file changed, 100 insertions(+), 62 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 89062d4084be..50bf6e8b0ff2 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -136,6 +136,10 @@ static int megasas_get_pd_list(struct megasas_instance *instance);
 static int megasas_ld_list_query(struct megasas_instance *instance,
 				 u8 query_type);
 static int megasas_issue_init_mfi(struct megasas_instance *instance);
+static int megasas_wait_for_adapter_operational(struct megasas_instance *instance);
+static void megasas_flush_cache(struct megasas_instance *instance);
+static void megasas_shutdown_controller(struct megasas_instance *instance,
+					u32 opcode);
 static int megasas_register_aen(struct megasas_instance *instance,
 				u32 seq_num, u32 class_locale_word);
 static void megasas_get_pd_info(struct megasas_instance *instance,
@@ -7495,6 +7499,85 @@ static inline void megasas_init_ctrl_params(struct megasas_instance *instance)
 	INIT_DELAYED_WORK(&instance->hotplug_work, megasas_aen_polling);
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
@@ -7653,6 +7736,19 @@ static int megasas_probe_one(struct pci_dev *pdev,
 	if (instance->requestorId && !instance->skip_heartbeat_timer_del)
 		timer_delete_sync(&instance->sriov_heartbeat_timer);
 
+	if (instance->adapter_type != MFI_SERIES)
+		megasas_fusion_stop_watchdog(instance);
+
+	/*
+	 * Firmware may still own the DMA buffers and pended DCMDs set up
+	 * by megasas_init_fw(). Quiesce it, as megasas_detach_one() does,
+	 * before the buffers are freed below.
+	 */
+	if (!megasas_wait_for_adapter_operational(instance)) {
+		megasas_flush_cache(instance);
+		megasas_shutdown_controller(instance, MR_DCMD_CTRL_SHUTDOWN);
+	}
+
 	instance->instancet->disable_intr(instance);
 	megasas_destroy_irqs(instance);
 
@@ -7668,9 +7764,10 @@ static int megasas_probe_one(struct pci_dev *pdev,
 	if (instance->fw_crash_state != UNAVAILABLE)
 		megasas_free_host_crash_buffer(instance);
 
-	if (instance->adapter_type != MFI_SERIES)
-		megasas_fusion_stop_watchdog(instance);
+	megasas_free_adapter_dma_resources(instance, pdev, false);
+
 fail_init_mfi:
+	pci_set_drvdata(pdev, NULL);
 	scsi_host_put(host);
 fail_alloc_instance:
 	pci_disable_device(pdev);
@@ -8007,8 +8104,6 @@ static void megasas_detach_one(struct pci_dev *pdev)
 	int i;
 	struct Scsi_Host *host;
 	struct megasas_instance *instance;
-	struct fusion_context *fusion;
-	size_t pd_seq_map_sz;
 
 	instance = pci_get_drvdata(pdev);
 
@@ -8016,7 +8111,6 @@ static void megasas_detach_one(struct pci_dev *pdev)
 		return;
 
 	host = instance->host;
-	fusion = instance->ctrl_context;
 
 	/* Shutdown SR-IOV heartbeat timer */
 	if (instance->requestorId && !instance->skip_heartbeat_timer_del)
@@ -8082,63 +8176,7 @@ static void megasas_detach_one(struct pci_dev *pdev)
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
 
-- 
2.52.1

