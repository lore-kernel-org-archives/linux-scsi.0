Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020761;
	b=uA1hjBCiE1I5cqD0ia2va83Ycuj4x4FWJGViFvoJzDMRNkNW67dcror/NmzOoXM1dn1x
	 Moli1Vpx7/1TtkK/ezRGN54lM+vPQzlvYBwGYsvCvNY1+nfQytp7MiVJMujg7bE+uPjw6
	 gPzIkh5sbe5Aofy1pKrHEGfJi29G9QPOrGXPFd9kRfV9lqalnvRb1uHTZ3ljzOteQxawD
	 s+gkjOmB63WyJbYClxZYCd7xrER9XcNXQBBxVRAlYxDU/9ZocTv+2PEuU2dk5L164sTBP
	 JN6eIe0kq851b6k8KJ7CMLtSaYm/TP10ZKcsMLOwY49erzyyxA5U1nCS8Eq6bySsLUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020761;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=hMOetLk7kLtfHfCGOErav3NLK8/YN9kWtLzCJ+H4Afc=;
	b=y2yHi/xWPc8fZSsrR2IcvwbNnL5tC9WB6A8yMYXtaFjS3hHot+Tr+aPBq1kkS250Yzgu
	 cY9hyeQJrlLeILClK9rgedrHXQetujspLUMPgHJzFfrT/bmWI1vYFGMEODxeP2wY9muPC
	 3sHlxm9o0iC3FZaehnhpm9CizVx0LPBMeIRpzvHAYv3w0QfW0yPyi1YqPgm3YJbtQ3VH6
	 3VOK4AR3nnHxhUGjNDOtqJIECXFpn/fhdd60eIJC77lTpv2ud9+ZhqG65rJP6fdJYx0lF
	 S4yW49ySXkddRT/LQlwHMo56Zkre7r3/TuuzPIu8NI7U/atDjICrNoBzodLNyhhNXvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=JaK8Rb9a;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8397E606A334
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 10:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8397E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=JaK8Rb9a
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso921302a91.2
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020761; x=1798625561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hMOetLk7kLtfHfCGOErav3NLK8/YN9kWtLzCJ+H4Afc=;
        b=P0hBGiVjpwMmglTdENrFgyAFAmC5xfvb+SN2lcrLLUpCv6Y2Tp77W8Exio4Q/CvPXI
         lDSqUBSFLrzeg1aGb0bCn9Al4N0k2qXZpyzQOg6uq4vFFg61bh895c+b1kQO5IU46yXP
         jlO6FT0MNw/yZCv7+roZtUrXK3qJGbFErZMYhIvH9NWswO16umBKUYvoPEi/hjN9hSfp
         RvUN1uYnoxKJUPRIqpHnkKK65klX+QoBM2HNkBa8gmWhlIIqP130AXf/HrvebHR16Uaa
         jbPEMooijEpZdk9Xr0P/glaIc0XO81ietZUrLCGzMyazUr8pxr9cD6/hpLbgJ4QsyR8p
         RCkA==
X-Gm-Message-State: AB4q+uFNBDCoWsps5KLDeVDpC1J/b91HN4vdfQk+jyg4CETZYPOJMae4
	9jtiQEqtyVXNnJpKnr4tIEcP9aNZogzmafkd5/1v+StG+PtlbagpzHM3wUOolBdkKFTmjxg1dh0
	sr/uIiraDDDyTuwEu91cUbmdjh3n7HVmg9XGKQyDjlRJhIHZ+Qut7P9fhJnRUD4couuBRiOfVwK
	yjRnQcblhKMohVENHSyHzMtYg2MxG+JITNCeP8O8Bl5qGpYBc2/u2y+lSPWzC3ObH98o57vFz5X
	ir/G/ifoRLnKb02LYk=
X-Gm-Gg: AZFdTZfZdBxp4eqJmO2nmCTOqSAe1goBlus2mwymg3EPrP8wVqoMGIoHAujawvoR3dp
	ygm8bmMoFcb7V7rrbNEb8Wjbc6b7BQ3cudTAKdJyTIfdmwcQm7QlVynSOCEwO62DfJq4/Si6hxP
	eMr+YmPgLfzNjUN0jLY5B4Zq2BAqDVtCjEy/qYuM4OPV/xxNhGpC7dbLUCBF8fNayXXICjfTxRP
	aPaM6rRKGhP6U/0+AcV0lZRCrRWs+7UR6FRKFPGvwCbsHd/DyTC2E9ArFg+GhqN26IhtOGb+oot
	HsNp/VUm3tAlUGi416iZtJcdDWZjXXCF+ac6Ee3JUYxyvtfA/xGi1hP4r4DegQ+rXNYK0Kl44QS
	6BuBMB63OCrFNaBkPmOJV4GPkSwtZZCQyPZWTg/MZh/dt3kUH1ySFjBFz1fXs2SMlXftCpqsOXr
	T+ncbhKF1lIqIBPulhljcouEwu3QGsc6wzfdEzftUVdGEKGZpmTwE=
X-Received: by 2002:a17:90a:d60c:b0:3bb:a34c:ee8c with SMTP id 98e67ed59e1d1-3bbbb4a15b7mr4605804a91.12.1798020760309;
        Wed, 23 Dec 2026 02:12:40 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bbb7532720sm1241502a91.1.2026.12.23.02.12.39
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:12:40 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f78875d311so8268385ad.0
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798020758; x=1798625558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hMOetLk7kLtfHfCGOErav3NLK8/YN9kWtLzCJ+H4Afc=;
        b=JaK8Rb9a8buhFOO4BUW5FoJ4qQxscL8ZltndMARnbT083ilvXAY9YkrBtNdTLEAAjO
         H7SRARIjRA6xz9g6lTtO9Qrm0lD1N0IneSC2yLT1uCSXVBC/tke4Rf49k7PpAthy9rvS
         TjdkB5gf2oKl+3r7pMk3Tnz5Xc/+o2LuwETj4=
X-Received: by 2002:a17:903:9cc:b0:2f7:5605:4f10 with SMTP id d9443c01a7336-2f772373befmr49335475ad.57.1798020758361;
        Wed, 23 Dec 2026 02:12:38 -0800 (PST)
X-Received: by 2002:a17:903:9cc:b0:2f7:5605:4f10 with SMTP id d9443c01a7336-2f772373befmr49335165ad.57.1798020757744;
        Wed, 23 Dec 2026 02:12:37 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm18166995ad.32.2026.12.23.02.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:37 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 07/12] scsi: megaraid_sas: embed hotplug work in the instance to fix aen_event leak
Date: Wed, 23 Dec 2026 23:52:11 +0530
Message-ID: <20261223182216.16251-8-sweeti.vandure@broadcom.com>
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

A pending hotplug event is allocated per AEN and only freed by the work
function itself. suspend and detach cancel the work, and if the cancel
stops a pending item the event is never freed. Freeing it from the
cancel path instead races with the work function, which clears
instance->ev and frees the event itself.

The event holds nothing but the work item and the instance pointer, so
embed the delayed work in struct megasas_instance and initialize it
once. This removes the allocation, the leak, and the lifetime races
around instance->ev. Cancel the work in suspend and detach, and once
more after the interrupts are gone so a late AEN completion cannot
requeue it.

Fixes: 7e8a75f4dfbf ("[SCSI] megaraid_sas: Add the support for updating the OS after adding/removing the devices from FW")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
Changes in v2:
 - Embed the delayed work in struct megasas_instance and drop the
   per-event allocation, instead of freeing the event on cancel. This
   removes the leak and the races on instance->ev. Cancel the work
   again after the interrupts are disabled.

 drivers/scsi/megaraid/megaraid_sas.h      |  7 +--
 drivers/scsi/megaraid/megaraid_sas_base.c | 58 +++++++----------------
 2 files changed, 18 insertions(+), 47 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas.h b/drivers/scsi/megaraid/megaraid_sas.h
index 8ee2bfe47571..4fa0d203a003 100644
--- a/drivers/scsi/megaraid/megaraid_sas.h
+++ b/drivers/scsi/megaraid/megaraid_sas.h
@@ -2205,11 +2205,6 @@ struct megasas_evt_detail {
 
 } __attribute__ ((packed));
 
-struct megasas_aen_event {
-	struct delayed_work hotplug_work;
-	struct megasas_instance *instance;
-};
-
 struct megasas_irq_context {
 	char name[MEGASAS_MSIX_NAME_LEN];
 	struct megasas_instance *instance;
@@ -2353,7 +2348,7 @@ struct megasas_instance {
 	u16 cur_can_queue;
 	u32 max_sectors_per_req;
 	bool msix_load_balance;
-	struct megasas_aen_event *ev;
+	struct delayed_work hotplug_work;
 
 	struct megasas_cmd **cmd_list;
 	struct list_head cmd_pool;
diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index bc5366a06d77..ef35d6d795b5 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -3279,20 +3279,8 @@ megasas_service_aen(struct megasas_instance *instance, struct megasas_cmd *cmd)
 	megasas_return_cmd(instance, cmd);
 
 	if ((instance->unload == 0) &&
-		((instance->issuepend_done == 1))) {
-		struct megasas_aen_event *ev;
-
-		ev = kzalloc_obj(*ev, GFP_ATOMIC);
-		if (!ev) {
-			dev_err(&instance->pdev->dev, "megasas_service_aen: out of memory\n");
-		} else {
-			ev->instance = instance;
-			instance->ev = ev;
-			INIT_DELAYED_WORK(&ev->hotplug_work,
-					  megasas_aen_polling);
-			schedule_delayed_work(&ev->hotplug_work, 0);
-		}
-	}
+		((instance->issuepend_done == 1)))
+		schedule_delayed_work(&instance->hotplug_work, 0);
 }
 
 static ssize_t
@@ -7503,6 +7491,8 @@ static inline void megasas_init_ctrl_params(struct megasas_instance *instance)
 		INIT_WORK(&instance->work_init, megasas_fusion_ocr_wq);
 	else
 		INIT_WORK(&instance->work_init, process_fw_state_change_wq);
+
+	INIT_DELAYED_WORK(&instance->hotplug_work, megasas_aen_polling);
 }
 
 /**
@@ -7810,12 +7800,8 @@ megasas_suspend(struct device *dev)
 	megasas_flush_cache(instance);
 	megasas_shutdown_controller(instance, MR_DCMD_HIBERNATE_SHUTDOWN);
 
-	/* cancel the delayed work if this work still in queue */
-	if (instance->ev != NULL) {
-		struct megasas_aen_event *ev = instance->ev;
-		cancel_delayed_work_sync(&ev->hotplug_work);
-		instance->ev = NULL;
-	}
+	/* stop any pending or running hotplug work */
+	cancel_delayed_work_sync(&instance->hotplug_work);
 
 	tasklet_kill(&instance->isr_tasklet);
 
@@ -7824,6 +7810,9 @@ megasas_suspend(struct device *dev)
 
 	megasas_destroy_irqs(instance);
 
+	/* no AEN completion can requeue the work now */
+	cancel_delayed_work_sync(&instance->hotplug_work);
+
 	if (instance->msix_vectors)
 		pci_free_irq_vectors(instance->pdev);
 
@@ -8049,12 +8038,8 @@ static void megasas_detach_one(struct pci_dev *pdev)
 	megasas_shutdown_controller(instance, MR_DCMD_CTRL_SHUTDOWN);
 
 skip_firing_dcmds:
-	/* cancel the delayed work if this work still in queue*/
-	if (instance->ev != NULL) {
-		struct megasas_aen_event *ev = instance->ev;
-		cancel_delayed_work_sync(&ev->hotplug_work);
-		instance->ev = NULL;
-	}
+	/* stop any pending or running hotplug work */
+	cancel_delayed_work_sync(&instance->hotplug_work);
 
 	/* cancel all wait events */
 	wake_up_all(&instance->int_cmd_wait_q);
@@ -8078,6 +8063,9 @@ static void megasas_detach_one(struct pci_dev *pdev)
 
 	megasas_destroy_irqs(instance);
 
+	/* no AEN completion can requeue the work now */
+	cancel_delayed_work_sync(&instance->hotplug_work);
+
 	if (instance->msix_vectors)
 		pci_free_irq_vectors(instance->pdev);
 
@@ -8958,9 +8946,8 @@ void megasas_add_remove_devices(struct megasas_instance *instance,
 static void
 megasas_aen_polling(struct work_struct *work)
 {
-	struct megasas_aen_event *ev =
-		container_of(work, struct megasas_aen_event, hotplug_work.work);
-	struct megasas_instance *instance = ev->instance;
+	struct megasas_instance *instance =
+		container_of(work, struct megasas_instance, hotplug_work.work);
 	union megasas_evt_class_locale class_locale;
 	int event_type = 0;
 	u32 seq_num;
@@ -8969,16 +8956,9 @@ megasas_aen_polling(struct work_struct *work)
 	u8  dcmd_ret = DCMD_SUCCESS;
 	struct scsi_device *sdev1;
 
-	if (!instance) {
-		printk(KERN_ERR "invalid instance!\n");
-		kfree(ev);
-		return;
-	}
-
 	/* Don't run the event workqueue thread if OCR is running */
 	mutex_lock(&instance->reset_mutex);
 
-	instance->ev = NULL;
 	if (instance->evt_detail) {
 		megasas_decode_evt(instance);
 
@@ -9035,7 +9015,6 @@ megasas_aen_polling(struct work_struct *work)
 	} else {
 		dev_err(&instance->pdev->dev, "invalid evt_detail!\n");
 		mutex_unlock(&instance->reset_mutex);
-		kfree(ev);
 		return;
 	}
 
@@ -9057,10 +9036,8 @@ megasas_aen_polling(struct work_struct *work)
 	class_locale.members.locale = MR_EVT_LOCALE_ALL;
 	class_locale.members.class = MR_EVT_CLASS_DEBUG;
 
-	if (instance->aen_cmd != NULL) {
-		kfree(ev);
+	if (instance->aen_cmd)
 		return;
-	}
 
 	mutex_lock(&instance->reset_mutex);
 	error = megasas_register_aen(instance, seq_num,
@@ -9070,7 +9047,6 @@ megasas_aen_polling(struct work_struct *work)
 			"register aen failed error %x\n", error);
 
 	mutex_unlock(&instance->reset_mutex);
-	kfree(ev);
 }
 
 /**
-- 
2.52.1

