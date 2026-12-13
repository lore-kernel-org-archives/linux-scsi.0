Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203124;
	b=fl9Knk2szs/5YE9eefXEt1DDCazAuSqcU6fcFSrWifPjl4GAAOLsS4GBp4lxhMTfnvYg
	 UnkLtmLela/+Ajn7TUgQIZ1fGeyY2Kdsqmxj6ADLNpp5dPt5jUYLXI/QUr4NVzYDO81HS
	 Fa2YNlYfuvXq//8+WvM+2xNVWMQqtttNdRIwHUybG8w9LwcOcoJRRL5nqW8h1ZUGyvIXH
	 UL7N9cuuYiAggcsVfAE7tmtRn3b44yQ+1a9Xa7ANWlwGLvuY43AdHG4ypZ2iWn4naEmoT
	 WAXMc4o9OJ8Ac7Lefapjr54rZMTkdWVuoNmrmS/m9cK3Qmxt4TbUPihSgpQTLgGRPCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=RBzHod+lkcC+igNJYMN5DSn983/tuIrqr0v7EvpJZZk=;
	b=yiWIJsEOoLje8mQmNnfN91p6beQ8XrHQt/18rh3gJKFsONyp0i+MlN4FSektcfMeUgEz
	 jHe6NGJUmGWAL/SVIq230qxvm23OWHBBgXZKLwI0etbRwe9OnP/ueDkvrFhGZA1swSQnd
	 eRtkRLn43/baGbH1qzzlM13QRI7vSzMMoV7u3YqFhWlRM2mp1vvvPDjVthC2mDlKCpC49
	 4JXTWIGz9JkLy751zlXIGyq8D9yPnaa+/0PAEPpK1b9XKqBJSMori0Oq4wcS8aT+S4xW7
	 ELZPZY89axjksYazfHhYwwuEmrLVB6NWRaTITaM9oDKMNFa/G+HAUnLPgot6HzpQeuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YmlyqY3t;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D86606A331
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D86606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YmlyqY3t
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386d1859e1cso2228183eec.0
        for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 15:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203124; x=1797807924; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RBzHod+lkcC+igNJYMN5DSn983/tuIrqr0v7EvpJZZk=;
        b=YmlyqY3tj6nawhBmDervqKcLBmJ28zyMbSgl2LNlQ4Vou5cskf6f+nu9wq1U9kr9KN
         /2LxD4hBf+DCXHB9INXcMm7IxNQAFnuPZd56jFUxFZ9mBF9j0skehB9kU5B9I+ct2nO1
         LP6+Dj760F5sIoD7irM6TXJQXm18UkpUKQLPEp8a6mNIacXm3Rs9gihhlrr0aCCDziar
         vHmPVciz9jVylNCRSvDzpz1wqtFxegR4+1gp0m/2glXi99wQtTTT/W/Z9bNiKAE76B0o
         zGJzIMIvNxZef3Fb1+KXevv5QxkJKQhlpWo5EOT1Zc1eDyLGUj3k7e7qmrQu72xUV1GC
         mcPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203124; x=1797807924;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RBzHod+lkcC+igNJYMN5DSn983/tuIrqr0v7EvpJZZk=;
        b=zd5XvAVuIqSXPx84AXEbyBoO+KuGiL74y3zdie1RkDxo5UfIPmvHIlAWMpwvKxR6ii
         6RnfGdknF7LvNps/XLoVWmdhx7HgEwqZGaunCWIT6HASCo1+poC3vk4T/8e3OUJR+3ca
         uSM54QIzWXgBNNmlzKn4fnRuF07i7mA8Pc+rAvBPix7ZpkpyqjotdyQoVuc5EZ8YyyWc
         3prZqraUuxQz6vvZkhEFN1+kIUw+MIBzI1gdAnsQn4icSZoEuE34RLMzpFuCUYOik+nh
         RXdovYCQxAInq0yL7z4E9/vU5L53wQoXRACsQ9wKck7klmUGoCLfMCarZynIadbOiXsi
         K5Bw==
X-Gm-Message-State: AB4q+uGX7U5/RD/XadX9xxoxgJ6ZTcU64L4JKPy03zvu2W+3SErF2uMe
	DjosyVgvLSSIkG4ThcSvyBM7sHU2BiMy3b9NteGMEh99pQ2iDb1HUoo0rtgaMQ==
X-Gm-Gg: AZFdTZcrP2lKOMxFGHO686P4WOBDq/BaiGCFLx7HDs9tH2qFBpyt93nYmYCCUGNBQzA
	/XAUdVETzL1HOukpxN3AWNBt+idSchgYfpgRFmI/JRzGduWldXpOliLzBRdNP/3lLU9TtuBgkrr
	7NxfNRFv1UJ3eui3x0JxlPYKNBQSWaPwzyS5VHoBVg963sMrjbe3sgCyx1VElYjn/j2NfXppgZg
	Qmw7Kg+m2e/P7ai0r8YCzP8s0qBsmxQcmRXmUiNNGJu+Qhg+zBA5ynm4mBnE5UA/soHAp9UebkB
	uLcSWLZFloT62BBLwhuYUyvlZf3CYxr/2iBw00tbRv3Ge2bT1Acp8S3ubynrPeYVXUcUsciJq13
	fKaOx2CVAf39HpyoIfmfVg93nEs7G5N6TQeoCujLuWE5kPVq3MetSx3At2fbXSzFE4IrQfaNIJa
	mjj1PRV8xyudwLY8lpLaGFte1uICsHkaCPIlHfr7g6rr01xHHkqpZtEau9ivB1w+ODyGfwsGzNn
	cfNS6KEhpca5UdaXa4B5qgXmALnYzmbZ4ypijalq8hdIME54AoT7yl/CtDbJOUeQ1DMWuD2JzUg
	ct5SnoClU2OCH2BwUkgZvaDRwtPMledDYoDHAcy94P8h0g2q/oOU4H0qm1BZmIubTrBTvmED7hA
	lV49/2GdIXBql
X-Received: by 2002:a05:693c:8348:b0:389:cd66:4493 with SMTP id 5a478bee46e88-389f48fd931mr5330786eec.17.1797203123594;
        Sun, 13 Dec 2026 15:05:23 -0800 (PST)
Received: from dhcp-10-231-55-133.dhcp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm25873961eec.4.2026.12.13.15.05.22
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 13 Dec 2026 15:05:23 -0800 (PST)
From: Nigel Kirkland <nkirkland2304@gmail.com>
To: linux-scsi@vger.kernel.org
Cc: jsmart833426@gmail.com,
	paul.ely@broadcom.com,
	nigel.kirkland@broadcom.com,
	nkirkland2304@gmail.com
Subject: [PATCH 11/16] lpfc: Refactor VMID locking and resource cleanup
Date: Sun, 13 Dec 2026 15:30:17 -0800
Message-Id: <20261213233022.89178-12-nkirkland2304@gmail.com>
X-Mailer: git-send-email 2.38.0
In-Reply-To: <20261213233022.89178-1-nkirkland2304@gmail.com>
References: <20261213233022.89178-1-nkirkland2304@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

	VMID changes are made to stengthen locking and harden
	other operations
	- Use hash_for_each_safe and move hash table cleanup before
	  the kfree calls in lpfc_vmid_vport_cleanup.
	- Make improvements to vmid_lock usage to close gaps where
	  VMID info was accessed or modified in lpfc_cmpl_ct_cmd_vmid
	  and lpfc_vmid_get_appid.
	- Set vmp->last_io_time to NULL after per-cpu free to prevent
	  possible memory leakage, UAF or double free.

Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>
---
 drivers/scsi/lpfc/lpfc_ct.c   |  3 ++-
 drivers/scsi/lpfc/lpfc_scsi.c | 15 +++++++++++----
 drivers/scsi/lpfc/lpfc_vmid.c |  7 ++++---
 3 files changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc_ct.c b/drivers/scsi/lpfc/lpfc_ct.c
index c4db8cb1e40b..863ea2c17533 100644
--- a/drivers/scsi/lpfc/lpfc_ct.c
+++ b/drivers/scsi/lpfc/lpfc_ct.c
@@ -3606,10 +3606,10 @@ lpfc_cmpl_ct_cmd_vmid(struct lpfc_hba *phba, struct lpfc_iocbq *cmdiocb,
 
 		hash = lpfc_vmid_hash_fn(app->obj.entity_id,
 					 app->obj.entity_id_len);
+		write_lock(&vport->vmid_lock);
 		vmp = lpfc_get_vmid_from_hashtable(vport, hash,
 						  app->obj.entity_id);
 		if (vmp) {
-			write_lock(&vport->vmid_lock);
 			vmp->un.app_id = be32_to_cpu(app->app_id);
 			vmp->flag |= LPFC_VMID_REGISTERED;
 			vmp->flag &= ~LPFC_VMID_REQ_REGISTER;
@@ -3617,6 +3617,7 @@ lpfc_cmpl_ct_cmd_vmid(struct lpfc_hba *phba, struct lpfc_iocbq *cmdiocb,
 			/* Set IN USE flag */
 			vport->vmid_flag |= LPFC_VMID_IN_USE;
 		} else {
+			write_unlock(&vport->vmid_lock);
 			lpfc_printf_vlog(vport, KERN_DEBUG, LOG_DISCOVERY,
 					 "6901 No entry found %s hash %d\n",
 					 app->obj.entity_id, hash);
diff --git a/drivers/scsi/lpfc/lpfc_scsi.c b/drivers/scsi/lpfc/lpfc_scsi.c
index 3f39cc065029..0bb9553107db 100644
--- a/drivers/scsi/lpfc/lpfc_scsi.c
+++ b/drivers/scsi/lpfc/lpfc_scsi.c
@@ -5477,18 +5477,25 @@ void lpfc_vmid_vport_cleanup(struct lpfc_vport *vport)
 {
 	u32 bucket;
 	struct lpfc_vmid *cur;
+	struct hlist_node *tmp;
 
 	if (vport->port_type == LPFC_PHYSICAL_PORT)
 		timer_delete_sync(&vport->phba->inactive_vmid_poll);
 
+	if (!hash_empty(vport->hash_table)) {
+		hash_for_each_safe(vport->hash_table, bucket, tmp, cur, hnode) {
+			if (cur->last_io_time) {
+				free_percpu(cur->last_io_time);
+				cur->last_io_time = NULL;
+			}
+			hash_del(&cur->hnode);
+		}
+	}
+
 	kfree(vport->qfpa_res);
 	kfree(vport->vmid_priority.vmid_range);
 	kfree(vport->vmid);
 
-	if (!hash_empty(vport->hash_table))
-		hash_for_each(vport->hash_table, bucket, cur, hnode)
-			hash_del(&cur->hnode);
-
 	vport->qfpa_res = NULL;
 	vport->vmid_priority.vmid_range = NULL;
 	vport->vmid = NULL;
diff --git a/drivers/scsi/lpfc/lpfc_vmid.c b/drivers/scsi/lpfc/lpfc_vmid.c
index 14dbfe954e42..68547145a1d1 100644
--- a/drivers/scsi/lpfc/lpfc_vmid.c
+++ b/drivers/scsi/lpfc/lpfc_vmid.c
@@ -1,7 +1,7 @@
 /*******************************************************************
  * This file is part of the Emulex Linux Device Driver for         *
  * Fibre Channel Host Bus Adapters.                                *
- * Copyright (C) 2017-2024 Broadcom. All Rights Reserved. The term *
+ * Copyright (C) 2017-2026 Broadcom. All Rights Reserved. The term *
  * “Broadcom” refers to Broadcom Inc. and/or its subsidiaries.     *
  * Copyright (C) 2004-2016 Emulex.  All rights reserved.           *
  * EMULEX and SLI are trademarks of Emulex.                        *
@@ -179,9 +179,9 @@ int lpfc_vmid_get_appid(struct lpfc_vport *vport, char *uuid,
 	vmp = lpfc_get_vmid_from_hashtable(vport, hash, uuid);
 
 	/* if found, check if its already registered  */
-	if (vmp  && vmp->flag & LPFC_VMID_REGISTERED) {
-		read_unlock(&vport->vmid_lock);
+	if (vmp && vmp->flag & LPFC_VMID_REGISTERED) {
 		lpfc_vmid_update_entry(vport, iodir, vmp, tag);
+		read_unlock(&vport->vmid_lock);
 		rc = 0;
 	} else if (vmp && (vmp->flag & LPFC_VMID_REQ_REGISTER ||
 			   vmp->flag & LPFC_VMID_DE_REGISTER)) {
@@ -270,6 +270,7 @@ int lpfc_vmid_get_appid(struct lpfc_vport *vport, char *uuid,
 			hash_del(&vmp->hnode);
 			vmp->flag = LPFC_VMID_SLOT_FREE;
 			free_percpu(vmp->last_io_time);
+			vmp->last_io_time = NULL;
 			write_unlock(&vport->vmid_lock);
 			return -EIO;
 		}
-- 
2.38.0

