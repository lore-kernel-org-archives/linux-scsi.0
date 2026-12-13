Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203120;
	b=y4+Os1k5ZkVSnzGlmAmTprIwkJRK3eMmUrfUr/upkMPb8BkMMmksj7xXeCQjOXg211ZK
	 +iUxG2qIztmPTBdeTDMDiFqYQSlZSMhw8a/ZTJn8YSJVogx+P/o/qcddqYWtFXI+NLlla
	 iNTu9VBcKWt/+bVjhjhe8jKKj8kZk1ZOpsuWjeKdBFjG4eGsI4JyCRJ9cSjW7JXxdt3Cz
	 ku0SVUwYczlTCKj/j0lFyEio4Z6cULqAFWRXWacH7Bsmoxw2KMEAmJRv2OdasipWthL+S
	 KA3WYQYP/7DlfZ2VCSG55KXLajbS7bezHwwpHH2u6ShUB6bjOMBkTUJwxymu3M0YUSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yAeuFFtBbRRZ88MWG2ltB5F+tXWuuk7wdfFmvT7Nzn4=;
	b=I9I8xk0UNzlpQhhRq/zTnQ36kmw9cqL3qtENz9wVJC4/ha1pTZNSF7ILJld6ofHJrnbI
	 QnExShc7di8cSbdL/4CmStP4yQoRrkljlAOOshsCT0BnXPtzTRTlkBnL2cnsO4IcsfgNi
	 aPStyu8GTxoeodDxBalrOceh2eoeq2kPyJ6lrC6rFIkcvdb3cnTrIszlv5WAwoXlIWkxP
	 Lb0pu7XH92bvRKYj0VrAGrH+QrMu72wXBmFTKKbKlsjRsa+CWx6bEe8pLF28sTO6rdSt4
	 VEO+wOF34YNUdxZa/0aOUClCw48g9C1rHb86vrbnsjw0ujVMda3Sn4u9SMMZLjdeeCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wZAVhAb;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E37F1606A327
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E37F1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wZAVhAb
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso5496296c88.1
        for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 15:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203119; x=1797807919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yAeuFFtBbRRZ88MWG2ltB5F+tXWuuk7wdfFmvT7Nzn4=;
        b=0wZAVhAbAFyfK3RZ9cvyRsIrXd+5jActBMK3iRdUi2j3vPiSHAbFx9HCnr3IX7EnBb
         u9Ofd8xuJn2EkZhaXKrXH9DW9pNV6Qh53ojhqtWmdMpxMyEvXUluAnR19jmADh5afzQe
         e2C6Dsx87UgwHb1QwOtWFep9GLO10o0smazwBc3R+dGinNGB/WWzNZAUPg8bYH6yW/Ji
         DVIxufP4eSyGQ6JzpnBl0WZIjexvMQgIKLV7cDHw6I7xA04hbezqd0IiIQNU5TMBHryG
         kYVS/fPVYZpS3pc4QU1/Ew7eKDtU8JoyFHsCRhwNJUiuA2wGtRLqezjIHbDU4A+d3hzk
         CHdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203119; x=1797807919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yAeuFFtBbRRZ88MWG2ltB5F+tXWuuk7wdfFmvT7Nzn4=;
        b=DGEM9umgpqBDfOI9Cfsd1wc3Bo4OFMLxkm6uNV23e0tn45U4Bwgxy5MC0xpAR8rysa
         yMBc7Z1xGmHlhqukAaqg30wGFMoFmrd6cJCmWoWn4Fy2LNPBZB7fgX9LCwvPKXGkTDIW
         clvH8UWpWc1p6e4T9tf9HYO6L82KLcHO20go1tqaJb9cf02QXktPAAhzcIdJYEYPw9O4
         +pFAOve6QjjggC531X3OvdjGxsF/tzxN6arjbXQUkiKEiKJXBW9UHFb7ATxCoIsIOOTp
         6Ib7CCxfbAT7ZjzkqRZuK28yiuOfwP4fmTl2cvXINWW4sVVfpH8BBgbgXd8wh50RSAzF
         U8Eg==
X-Gm-Message-State: AB4q+uGjGgMV3Zw3AFdcmLAuzgDlYPuqPcFGgExqRnsHXi8q7mfVwWFy
	dFNIuS8xAXST05FYhXYfZpJHKd4VTVuKSxTEKeDL/AxG2/nSUKFEW+S0i5UGkw==
X-Gm-Gg: AZFdTZfqK0uLZfs/XSKGmTz1kBmg7moVyFVtb+4+IibxXaV2tipygA1Uc/CvT7BSIgO
	B9/umae4hMoMhLbFtE4UMnl/XCRkWD/dtIBdhV14dPNV70/znM/dpVEDpGl8pDFI6+PQP0QwUJe
	tkT+aFPNH3kjfdUx+lhthhEHsLc88d43ttpa9F/3OEQG1t/8VPJ5jSEFDkv0sc14roseRcBEGx6
	VnFgbXYA8fVadwgtkU6wOqBzVm3e6xvrDvfWFaVWih4GTp0j0Hz70jz2ZTQXd7024HBFU1rPYa3
	jqXD5vZ1x7y81jqKbmwEQmAUXIvpQjLwxBQcsRPEDrCM/NaoliOz9A1Bs2hYLr8rh+1KL9KCti0
	2RfnAeBaFW8OIKi+yV6JdwRt1H0v6s4YVjC3ZaAmLYkvlId8anvIpn9h64pxoOLINI8O3FIitrk
	lxvDedpt+NoneNzDIdg7raBXS/OJhs9TwMX3ECYrnxZoe3iBf9WhiynAhRm8djp+MVDRTUxlhQm
	RhK29SnWT59dT7+I2pF3emc1Br9o1e/Mqpx5851iVcA1Gq2HImKHbalKSV1p0SSH/l6bS6WzUiw
	Wy/DpIJfqiLP9bgvj3i7LWX+xhb0waWZD6F1KjQeGwXH6y+JPQmUq5OmH3BRGuWmV/ZiTH6cdSw
	AoALY+rYwQ3ya
X-Received: by 2002:a05:7300:7c0d:b0:375:50d9:474e with SMTP id 5a478bee46e88-389f61e2d1cmr6547917eec.4.1797203118811;
        Sun, 13 Dec 2026 15:05:18 -0800 (PST)
Received: from dhcp-10-231-55-133.dhcp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm25873961eec.4.2026.12.13.15.05.17
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 13 Dec 2026 15:05:18 -0800 (PST)
From: Nigel Kirkland <nkirkland2304@gmail.com>
To: linux-scsi@vger.kernel.org
Cc: jsmart833426@gmail.com,
	paul.ely@broadcom.com,
	nigel.kirkland@broadcom.com,
	nkirkland2304@gmail.com
Subject: [PATCH 06/16] lpfc: Range check user provided tag before use in lpfc_issue_ct_rsp
Date: Sun, 13 Dec 2026 15:30:12 -0800
Message-Id: <20261213233022.89178-7-nkirkland2304@gmail.com>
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

	A user provided 'tag' is now range checked in
	lpfc_bsg_send_mgmt_rsp before calling lpfc_issue_ct_rsp
	where it is used.

Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>
---
 drivers/scsi/lpfc/lpfc_bsg.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/scsi/lpfc/lpfc_bsg.c b/drivers/scsi/lpfc/lpfc_bsg.c
index 4d3759bf4d17..5441fd88a008 100644
--- a/drivers/scsi/lpfc/lpfc_bsg.c
+++ b/drivers/scsi/lpfc/lpfc_bsg.c
@@ -1600,6 +1600,12 @@ lpfc_bsg_send_mgmt_rsp(struct bsg_job *job)
 	/* in case no data is transferred */
 	bsg_reply->reply_payload_rcv_len = 0;
 
+	/* validate tag is within range */
+	if (tag >= LPFC_CT_CTX_MAX) {
+		rc = -ERANGE;
+		goto send_mgmt_rsp_exit;
+	}
+
 	if (!reqbfrcnt || (reqbfrcnt > (80 * BUF_SZ_4K))) {
 		rc = -ERANGE;
 		goto send_mgmt_rsp_exit;
-- 
2.38.0

