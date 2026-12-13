Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203119;
	b=F9pGCxNDZGXgp8udtCsxIfr9419uFqHSjTwh7k+mowyZW+hnXqUPdiuDPfRAU8tjwy/h
	 0v1QyteVjUQE7tW5mp00Aw62Z/SL60xxYBZnVwq5H2g3uKoHaXnCrgmLTZlTK1rDQjhi1
	 PiBhhSejCYRzyN5icegCrJQvnJU14XErZEi121yI0bmSPd6KhE93UNc+pWoEF9uKsbXPr
	 XIzoC2DVEEmB26McxKazGiExo1WIuqCTXHlMuMKNXejZzmGBGK3GmDqEolzSABZ9R41fI
	 YUcKQ81CHGy53YFp6MIrwtDKZu8IQh1cYaglKt+x5mkM1i1Lg3+r2pQ9NYQUiZsk47Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=66V/2eSJfUtQawx7yX3j/+8Md8BQgH26ztLsUadu1ng=;
	b=eP+NVxKP7gIBkNWB85blyKUBWPfMjbzH3Gacjz/+FOtSbzKYMrTvzdjqHATvZdN+1O38
	 Tc2jYd6TWyU+/IVaPcvsPsnIS1R481vdFm1ii88CpPVT4KJKDN2G2LNu+a5YmNel80jmB
	 ITmjcRlr8PEF/DcgUk6LvTZHguHuTYRt1BW7x791nAzQMo2OnwdqqTVdv99SNHvQEcz2l
	 e9LRhEc2oa+qXy92g7zUMlKdIEXRGhKB9SAKB6nY02c23Yhk+CRpEW86kRF+UeJOzikbQ
	 EW+ePRoPRnOSCjQy8Muubn7T48Y67kzcqtzfkbnkIlHilfu2OUSx8aPAwOUhSRGFIpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zTkWIgl5;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F6D606A327
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9F6D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zTkWIgl5
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso5033111eec.0
        for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 15:05:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203118; x=1797807918; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=66V/2eSJfUtQawx7yX3j/+8Md8BQgH26ztLsUadu1ng=;
        b=zTkWIgl5y15ob5NaQKMKriDlqYqDuuGd5dCpTirfDuP3vlh+rR8uKmQtpPMZdXkjal
         KrKAE3xqgF7TD3ap5UuImAyAPEwTGUrwFb9KVfH31aCsm/vGp0dCVn82/rmP8EP1w3HS
         vDup17a0rlm+lO8MSI3pZdgqkPOHlzEHbJdmbSj1yCSpTLAYyVWfI4EyRmkzrNdYJmJR
         dfj+OUxWsWSkHfZeNdhu5aRddch1K8u5niF4u8ZivkdAp5LqFmsIswo7O4XR85JbsFbT
         Llq9TabqX36o+6nxEa+GGp+yB3JYh36h9/I5hQ9lUbU9SmQuOJBcaw+UZKHwVyx4iBQ4
         9g9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203118; x=1797807918;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=66V/2eSJfUtQawx7yX3j/+8Md8BQgH26ztLsUadu1ng=;
        b=2UhWQStNPYTAYTQryIn1Fdt7CpnwjW6qs5PGyexrZ2DduKkWkyo431drcJdw8AxzTH
         DsBpY9tgdLDXcHzsQpE1cROqltRQupOcJlWN3IOZmfyGgpyO9vCJmEhgPZXKEuwYs3oM
         P54DEQKX+KHYwcmLYnlDE9Gm+T86ahLdnTgP0h1mhXhCNJgzVnHOEb9QwpojZjS4xVnf
         86LIzkpKXUgy6cSBpX7zA4zbn2W9Nvgf4Y2niT3qrQ+n0Sh6vS6Tvv1K+Mv1tFiACbYC
         pDToE+dZ0dfV/lCPREfkXt6+Of3lyyovzmioA1eqryJ6RDIPXaz7ic5np87GW2m1oUlt
         RqYQ==
X-Gm-Message-State: AB4q+uFTrDfL3xEypEbzAoaABDHC/XEIvZbD4BuGhNhOzf0pyHuFny7m
	YkGvfgelWKpXbshL7eQFn/sTBkKBmy0twPctSlBpUbeAk3e1HxFN0vRe7q9PKg==
X-Gm-Gg: AZFdTZemYSQsJWfzQlqgpeSqlALaNDHXQ2q8VqK+R5BponkyHBW9916j414gDEYjOrY
	9pjXQzUnVJlhGwQyEhW5aeuwgmrntBYoF96+9vdh1DaV0Ab98mk0Kz+C2MCTTIu7srhXd+vvBke
	AHF0EkCCmJpl/oXGPwOPUgjqk9dn+r0rRbpUCqUkeNCYt/9sWmjaDGEpXXOgcG4N+MAcjnuy8JF
	kBunFJmuGkNAZPtnCxik6JikhlQKq2paOXZDWKDl66Dga8rbpF6Ap9RJ0jvkl2WvH02eqjwCyFM
	HMjn7Gl4mtCJlmU80cDze/HcDRXtWFwJQtIDu+2Fh+e4GkmN7WJX6VFbYVZ+WCqn8onwJjCdvxr
	BOir8iCrzNC1i0f2Lv3TUXwvr7eZEkV0wxox28B7QTOKK3GajdMoI7cCSZObyxny1EekeGaNxGE
	/cvTFsvctCURG6ZXsBoXatULbrAnREaq4eZQEKP+MqzW9x4l7ujVwYrL5LjbeTYaTkhg21SamHU
	cLKTmngQhCu2TN4ChhIyNoqdnXUgZ7wETZ5FxwIhgUBnDG2ButE7jqqvaOir5HGqdPE6TTZrhBz
	EyB0KRyH31DY9RofziL8wqKp+Rx4arOQpO1t5Z2knjFFSJFRGtG8udOUN8ejzsErB35gmUotrqT
	B9GwGgYBuPjHp
X-Received: by 2002:a05:7301:fa08:b0:389:cbf4:eb31 with SMTP id 5a478bee46e88-389f6393cb9mr6188013eec.8.1797203117811;
        Sun, 13 Dec 2026 15:05:17 -0800 (PST)
Received: from dhcp-10-231-55-133.dhcp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm25873961eec.4.2026.12.13.15.05.16
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 13 Dec 2026 15:05:17 -0800 (PST)
From: Nigel Kirkland <nkirkland2304@gmail.com>
To: linux-scsi@vger.kernel.org
Cc: jsmart833426@gmail.com,
	paul.ely@broadcom.com,
	nigel.kirkland@broadcom.com,
	nkirkland2304@gmail.com
Subject: [PATCH 05/16] lpfc: Improve lpfc_issue_ct_rsp error exit paths
Date: Sun, 13 Dec 2026 15:30:11 -0800
Message-Id: <20261213233022.89178-6-nkirkland2304@gmail.com>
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

	Multiple corrections are made to lpfc_issue_ct_rsp
	error exit paths.
	- Add missing node refcnt release in exit path.
	- Two -IOCB_ERROR status returns are changed to IOCB_ERROR.
          The caller only checks for SUCCESS or otherwise.
	- Set job->dd-data to NULL in lpfc_issue_ct_rsp error exit
	  path before dd_data is freed to avoid potential bad access
	  in the event of a race with a BSG_TIMEOUT.

Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>
---
 drivers/scsi/lpfc/lpfc_bsg.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc_bsg.c b/drivers/scsi/lpfc/lpfc_bsg.c
index 7354ae9ba8e5..4d3759bf4d17 100644
--- a/drivers/scsi/lpfc/lpfc_bsg.c
+++ b/drivers/scsi/lpfc/lpfc_bsg.c
@@ -1,7 +1,7 @@
 /*******************************************************************
  * This file is part of the Emulex Linux Device Driver for         *
  * Fibre Channel Host Bus Adapters.                                *
- * Copyright (C) 2017-2024 Broadcom. All Rights Reserved. The term *
+ * Copyright (C) 2017-2026 Broadcom. All Rights Reserved. The term *
  * “Broadcom” refers to Broadcom Inc. and/or its subsidiaries.     *
  * Copyright (C) 2009-2015 Emulex.  All rights reserved.           *
  * EMULEX and SLI are trademarks of Emulex.                        *
@@ -1534,7 +1534,7 @@ lpfc_issue_ct_rsp(struct lpfc_hba *phba, struct bsg_job *job, uint32_t tag,
 	dd_data->context_un.iocb.cmdiocbq = ctiocb;
 	dd_data->context_un.iocb.ndlp = lpfc_nlp_get(ndlp);
 	if (!dd_data->context_un.iocb.ndlp) {
-		rc = -IOCB_ERROR;
+		rc = IOCB_ERROR;
 		goto issue_ct_rsp_exit;
 	}
 	dd_data->context_un.iocb.rmp = NULL;
@@ -1542,7 +1542,9 @@ lpfc_issue_ct_rsp(struct lpfc_hba *phba, struct bsg_job *job, uint32_t tag,
 
 	if (phba->cfg_poll & DISABLE_FCP_RING_INT) {
 		if (lpfc_readl(phba->HCregaddr, &creg_val)) {
-			rc = -IOCB_ERROR;
+			job->dd_data = NULL;
+			lpfc_nlp_put(ndlp);
+			rc = IOCB_ERROR;
 			goto issue_ct_rsp_exit;
 		}
 		creg_val |= (HC_R0INT_ENA << LPFC_FCP_RING);
-- 
2.38.0

