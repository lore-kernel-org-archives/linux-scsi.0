Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203121;
	b=yXxceqMeXqJcW0Uc77BcxS9F2kM6b+tiK2rE5SD0I7AIovwZsCh0zdNIlCiZ/waWVFHp
	 UJ9OkZabuS9pJAaZ8oluee8Heev2Wa3SNEncdPwOsBrr1o1lnVeXLlUQIQ2dMe5egGCdR
	 umJUeghoOttZP6ZFClFbaZDp77WgKHGrSQwFnNb0rABBvvfazSubgdsciGiAxb+jJReYS
	 fHklyWfGvieq+jS6yZYXoQI4+r5OthdwArxRHb8O6sO9I+E3N6WDRMD2eR2w18bcaQHNa
	 9TC8K0fl+U4PdCLTx2mgHH7eAgsaIJJginR7v9QD37pqAo4dEer0m4EVQYDwg+KLyTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ff8tXEgKnVY4fC24aXtyHjRpCGsnSPZL8ubDFZpOsG4=;
	b=OZxxLnjc4zcwqjG4pcfHjGVskbky+jjJnNJgNX7eX20YSnaletIOO3UROmsrjZrI3UIN
	 AvYkPMA7gg8DpuAOu4B8TZTToj81QHiHOo0YD4Ia+Xlub9z0MtszvdvChB4QoL3Tj/qEf
	 xsxjka6W1s5sU8gsFP7bQ7jAs3rIy5PLB8l/NGSHfuKU1KM8Ae2MJeQkvg2/rFTNghviZ
	 nfDNF+/QX0DlhNsDIcWk4ENqYCg6NE4tRMHkGS7pMcgzvtafxAqWnLP0/kYhOBIa+Pi6X
	 lfHz/IktamisKnyQv0JN1Im+5lXN/SGGQ5dgN+60ZSdzNIXW6To7XytEKqAUjMv9q8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHO6F6QV;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D80C606A329
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D80C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHO6F6QV
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3866a784546so3561177eec.0
        for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 15:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203120; x=1797807920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ff8tXEgKnVY4fC24aXtyHjRpCGsnSPZL8ubDFZpOsG4=;
        b=bHO6F6QVQIl24/3jskzh2NO0OvH7k63OHQMz61KrOkJNDQbiVPRTXPmWPC6T0d5Uxj
         0g28ZXw+H2R8QGR1GRp0lyhP+MjXwqsD9jKzF0mmFONCumpUdC4fnmowi34GBpYs7aB0
         LHTyYKmC7ESdKSAhidtChwzKdpcFpWevRnfVvx+giDGzmSyQ+oS/TAWQsjGy6IOnKl7l
         paBF84VpYMm4jjv5oe16/ejY1IDmxmSNMGhxeS53Abvucpk3COU0S9gUdY/q2vNcdlcQ
         cIghpmSC9Fz4v5QbhvTfNtfT5t+YgrjGRmEsiKwLzAQ8aNjxQWUTxYkPU/rWkRJXmTiN
         1/Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203120; x=1797807920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ff8tXEgKnVY4fC24aXtyHjRpCGsnSPZL8ubDFZpOsG4=;
        b=dAuRQ4rtQtPjDC0axULTl82QTha2sA5RyVK//q0suug3/nWy68iFZcs9P/ihoLZxEr
         k35BpKmpAOAu75hLVm5wI3Hw9v7lvf4gmDn5mOC3njfT6TPnWEgkyWgBHjXvWDOTfzrv
         pHJvm+8PpZQP6rjonWiK8qipyvtzDmqeYD6BZxsgYeIYkVfghbO9CMOLDn5bUJ0tG3tr
         59QqZzqxPf/GK6Ccj0cXWKNfxkecJYX/4LwJN8kyb1OG0sJOVrqoIC42NYSYAQBT27ON
         PnScImrbmtdWdJxoj6KMO+ueEqg7QkilD/eFoibBW+gC7vT/pcXZ9zM8BZlAIzZKrpnC
         qqWQ==
X-Gm-Message-State: AB4q+uEAWgjrpL1LY/0TbUeJ8/tv4b1/EFBCatc2W9mrbZZcjL7J7Ri/
	Yth51t1mSUuwOIhFj2GiMAXH2X4VCp5f/we/rkoISlD5DcBlOflzRAou8yqytg==
X-Gm-Gg: AZFdTZdfgwH5PfQPdcFaixsmQL3vpd2ScVX6U6XPiB6WelnnoxvSOPB0GXYyjNcCK9c
	0IdIvi5lr2TzhC4G/sK0PYof+VVy9KB2mZ/u7YtOo1PdSurEZmWBmy9ZlOmuqyyHtUQAzGKpbHi
	I8FqTyp9Mcv0QqgYMocMC+8f4a3hXajYz0lllIhKX9ACCi8QaXg46SJ81ArR2/HLRJUBcUdrcJe
	5PmkHy6z8wGJDmvo2ihEm/mAeUCA9Jqwt5cugBuJvwkU6u/wecrwh8rgQwPNkrzleeUPCafdaJ9
	7q4cLouiBA2O6wPdK9DwfogLlF57Eh75OURsVZTNIyPZEpk6ZgyXQ66N1jO41BrRq6RRxBq/BbZ
	BK7tHPGvaR/XfzoSn+OPSKyHXRkBfm/5AZYOl8Xwn8EMYlESCLWRsMHg3kiqryvLWREv5jCvxB8
	4njDT6rGADynRWlPo/k4XkytXgrZHKLkBNRvOE2YmuEztlnK1AcWBTv4vZAl0Mxu0XupzCFnSSC
	vuM60DdYKjXwPVQoai6KpFHX583dZKGmzmOAm41hI4/fs/hz2CXiz3ELYVGN2572UgFaFafdBF/
	7tImUcKYoe5u4cEBLvk8RCJtddD8UvrimSrWaZbSMMkdfkX9SAbFL/4nBnOlTF8HFITGcomc0QN
	7G0Hgb5Cye6ZNXpIQ9i+Lu+kA/5XLG6A36g==
X-Received: by 2002:a05:7301:6506:b0:36a:15ee:c20e with SMTP id 5a478bee46e88-389f63d8430mr6560588eec.33.1797203119754;
        Sun, 13 Dec 2026 15:05:19 -0800 (PST)
Received: from dhcp-10-231-55-133.dhcp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm25873961eec.4.2026.12.13.15.05.18
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 13 Dec 2026 15:05:19 -0800 (PST)
From: Nigel Kirkland <nkirkland2304@gmail.com>
To: linux-scsi@vger.kernel.org
Cc: jsmart833426@gmail.com,
	paul.ely@broadcom.com,
	nigel.kirkland@broadcom.com,
	nkirkland2304@gmail.com
Subject: [PATCH 07/16] lpfc: Rework calls to lpfc_check_unload_and_clr_rscn() helper
Date: Sun, 13 Dec 2026 15:30:13 -0800
Message-Id: <20261213233022.89178-8-nkirkland2304@gmail.com>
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
Content-Transfer-Encoding: 8bit

	The lpfc_check_unload_and_clr_rscn() helper tests
	and condtionally clears lpfc_vport flags.
	To test both the FC_UNLOADING load_flag and the
	FC_RSCN_DEFERRED fc_flag, calls are changed to pass a
	lpfc_vport structure address to the helper.

Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>
---
 drivers/scsi/lpfc/lpfc_nportdisc.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc_nportdisc.c b/drivers/scsi/lpfc/lpfc_nportdisc.c
index fb8844c69491..7d53d3c88aa7 100644
--- a/drivers/scsi/lpfc/lpfc_nportdisc.c
+++ b/drivers/scsi/lpfc/lpfc_nportdisc.c
@@ -49,14 +49,14 @@
 
 /* Called to clear RSCN discovery flags when driver is unloading. */
 static bool
-lpfc_check_unload_and_clr_rscn(unsigned long *fc_flag)
+lpfc_check_unload_and_clr_rscn(struct lpfc_vport *vport)
 {
 	/* If unloading, then clear the FC_RSCN_DEFERRED flag */
-	if (test_bit(FC_UNLOADING, fc_flag)) {
-		clear_bit(FC_RSCN_DEFERRED, fc_flag);
+	if (test_bit(FC_UNLOADING, &vport->load_flag)) {
+		clear_bit(FC_RSCN_DEFERRED, &vport->fc_flag);
 		return false;
 	}
-	return test_bit(FC_RSCN_DEFERRED, fc_flag);
+	return test_bit(FC_RSCN_DEFERRED, &vport->fc_flag);
 }
 
 /* Called to verify a rcv'ed ADISC was intended for us. */
@@ -1619,7 +1619,7 @@ lpfc_device_recov_plogi_issue(struct lpfc_vport *vport,
 	struct lpfc_hba  *phba = vport->phba;
 
 	/* Don't do anything that disrupts the RSCN unless lpfc is unloading. */
-	if (lpfc_check_unload_and_clr_rscn(&vport->fc_flag))
+	if (lpfc_check_unload_and_clr_rscn(vport))
 		return ndlp->nlp_state;
 
 	/* software abort outstanding PLOGI */
@@ -1794,7 +1794,7 @@ lpfc_device_recov_adisc_issue(struct lpfc_vport *vport,
 	struct lpfc_hba  *phba = vport->phba;
 
 	/* Don't do anything that disrupts the RSCN unless lpfc is unloading. */
-	if (lpfc_check_unload_and_clr_rscn(&vport->fc_flag))
+	if (lpfc_check_unload_and_clr_rscn(vport))
 		return ndlp->nlp_state;
 
 	/* software abort outstanding ADISC */
@@ -2055,7 +2055,7 @@ lpfc_device_recov_reglogin_issue(struct lpfc_vport *vport,
 				 uint32_t evt)
 {
 	/* Don't do anything that disrupts the RSCN unless lpfc is unloading. */
-	if (lpfc_check_unload_and_clr_rscn(&vport->fc_flag))
+	if (lpfc_check_unload_and_clr_rscn(vport))
 		return ndlp->nlp_state;
 
 	ndlp->nlp_prev_state = NLP_STE_REG_LOGIN_ISSUE;
@@ -2366,7 +2366,7 @@ lpfc_device_recov_prli_issue(struct lpfc_vport *vport,
 	struct lpfc_hba  *phba = vport->phba;
 
 	/* Don't do anything that disrupts the RSCN unless lpfc is unloading. */
-	if (lpfc_check_unload_and_clr_rscn(&vport->fc_flag))
+	if (lpfc_check_unload_and_clr_rscn(vport))
 		return ndlp->nlp_state;
 
 	/* software abort outstanding PRLI */
@@ -2902,7 +2902,7 @@ lpfc_device_recov_npr_node(struct lpfc_vport *vport, struct lpfc_nodelist *ndlp,
 			   void *arg, uint32_t evt)
 {
 	/* Don't do anything that disrupts the RSCN unless lpfc is unloading. */
-	if (lpfc_check_unload_and_clr_rscn(&vport->fc_flag))
+	if (lpfc_check_unload_and_clr_rscn(vport))
 		return ndlp->nlp_state;
 
 	lpfc_cancel_retry_delay_tmo(vport, ndlp);
-- 
2.38.0

