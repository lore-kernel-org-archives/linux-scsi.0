Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203116;
	b=t5e2xTL/+cvQLpHlWQ1BIO2hxMxijaPfAMSDJaaP/TlBnAuu+cIkWvGjoUXNZzjv5vvE
	 VM7SX2+fTodCMWLqHXKYrZReT4FUjZ/ozbvouLaMp61Qbbb7exVPUWcqlZxbYLwcjyEaa
	 OJiGbsUOaAsBlpOlwV0+yloZ8eqX9Z42fX6ay7hJycYWWb32M/rZ8mYPM7vcBI3TeKiy4
	 me43bXDAOvXHuZ3iPII7njYCu1+Lqj1Ql/iVxye623ixBpdb81GDvvFMUkc4d09GpPpXz
	 h3KABXSAE33E6K3+s7RPIjhWPF0/nor86vig9wUG9kTZY+4OGzTJTNgRC16AgsR4F8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Odr8h6NwDgjNZy5xx6oY+MDgBvM45qBaGUGMGxCLT3M=;
	b=2ePuS/5jotQ+Bzn3NJCbo/f/s7aUsiR4OX2Fd07zHwUXqbZE4pVH656ZV+3yYeCOsOu5
	 03GNFZczEqUvOFSViZXFDMeDP8HHpaS0UFZZXoiAvjdyveFoM+PLJ3XLEpDYsuOWMEx3q
	 ZW5jlqiUrqAyAsP2UpbXI7xlyWczyR+/Suiy7/o8bhS2ZvzLEjipHPi+MwZR6LvPtW2Fv
	 cbOo6n5S4n2VdFLph+T+oX57Fv/ItxCZhzRf7vHCNxz9Ylz7mJWgnZUU+rmqa3XS8/Yk5
	 i2nzXamqXQWp17B9fZPNn5ZD8BDgAzVuJLlrk6EEcM98XiAR5MPI4NE4ZbLC23gaUXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1Odz2bZ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B70606A338
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99B70606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1Odz2bZ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3869f03af6aso3127116eec.1
        for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 15:05:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203115; x=1797807915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Odr8h6NwDgjNZy5xx6oY+MDgBvM45qBaGUGMGxCLT3M=;
        b=M1Odz2bZzhu+5aLEp1EkYnEEOOUjO514xKFdtyUcM+T/4SlWwmP4rRUM+UYFDkeTNz
         sfN5+qXt15/vqEqq+ssvNoFL6GxlO0eRcb0URCRDSpJ4Vbc4pZcCInah4FfXWlku1rA5
         BU4wfmewONtChhKRqtuaVLqbcNkmgLqp02d9ZewT94HrZmWo7M6JkKOJ1Gz1xsYGm3tE
         59uA8dS1OWKs1/6n9YORJx/cTt+QTE2UA2ZypasmcfmAPd3L+F88uosfk+o3jpOIJykO
         8t9ZP6LTubWTRDrqKvtU9qqDwY6ahbj3t04sH9YDuzd8+XMzjdGMl+YtZ2V+GkX9UaMZ
         1k2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203115; x=1797807915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Odr8h6NwDgjNZy5xx6oY+MDgBvM45qBaGUGMGxCLT3M=;
        b=zL3JD/zGswZTsFNT8/YSQ5kEW93VxahxaY8SeImxd+ktYsEg4RA89vmGit/PiRmCXW
         slY15qzZH9XMmex2x6wFDqmCRphnrQDMQ1gKbfov2QjFaDd0LP9HUudu/DYmic3vkyUk
         0qV/jx3SF/7rlRwQ/l6tMIeBAI7er35ssT8v4NVmJV7n/FSfREMNqZ4LEArYkAOCrxBx
         wC0LoZd96Lws3cX5TwbPykigdQItRjSnjqk7GENzOEcWRY5ofMkHmcDFlLlSnnt1/gZN
         3OiAVMcH9ABvZJ8/YLDksgoADn3HChDHlqOELq0N/r8uRNGVari95f3mMbxpzM2dGExe
         Xz3w==
X-Gm-Message-State: AB4q+uEFYvNUQ8aj+rb2f/ZN32zvBAJN2h64Z0cm1DZMYZbFRz/uiGun
	kfsSfWTGF8IG8Nt3CU0jvmmEsYnkMlqKBMLKVLF8iUpZTgh3Z7909+G4PidwEg==
X-Gm-Gg: AZFdTZc1BIt4kcatAgMuCe7ft+X/UiT2s5rrEMtEiRWKRjDrkx/a9mstZnsWfUlD/vO
	LPteiXlUOrwynwHhK8b22QwSDehAmRMZxVx3chOw4gqNy/Wtdr/Im5rOwYsFSe5A4iy8hpByl/q
	/T995+734DjEYhLCiK68tIanLWP7p7eth6t0MZQNaTLzyMcGa2eV+ma2hfzsSYbE8qiA+RuORxi
	d+tD5gwJ6HHqoIzgt/WhnnlrTvZrvK9+rwUA0t/d/dNZp505SW7pre2NeV1vKNPFcU07vgo+M3h
	8Wby7DOWdBNAFXd5xVZk/TbqeiWIO1kWq996ULYlcoV8xeBbimUxcmrO2eVL/HrPs1IpBO8BKSb
	R/iY0X+VUQMEW3g2pOikqr9VS1P4ku7vebMs5ZJSFXhdytyRvmlnC6tPbtIsw1PGYNcJ/72vHs/
	zSfok+FpFkEPI0b1H/Bl3+mQnLByO1+K+SEYs1NkcaBaMwnpYIeDaDswmQxgclyufvLBNo+t92T
	SgQZOATVQuH4iY95GBZpijM0l3lh9tpBPxs5V6NYTss9WEHn/ke1Ro6hWlJw6btW011QHHykx95
	AsNkjBD3fSE8P/yw/MaeyeM7ZsBlnndJ6VfUiQvcKMH1KVsb+y4hhJCZYuGRBJuEFkgDdJLFNsl
	s+EfNJ2nQKXvxU6Q6IEzxlPGxBUastvO9sw==
X-Received: by 2002:a05:7301:da10:b0:386:6685:1492 with SMTP id 5a478bee46e88-389f48c11f5mr5118065eec.12.1797203114379;
        Sun, 13 Dec 2026 15:05:14 -0800 (PST)
Received: from dhcp-10-231-55-133.dhcp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm25873961eec.4.2026.12.13.15.05.13
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 13 Dec 2026 15:05:13 -0800 (PST)
From: Nigel Kirkland <nkirkland2304@gmail.com>
To: linux-scsi@vger.kernel.org
Cc: jsmart833426@gmail.com,
	paul.ely@broadcom.com,
	nigel.kirkland@broadcom.com,
	nkirkland2304@gmail.com
Subject: [PATCH 02/16] lpfc: Improve handling of fabric controller FW registration failure
Date: Sun, 13 Dec 2026 15:30:08 -0800
Message-Id: <20261213233022.89178-3-nkirkland2304@gmail.com>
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

	If FW registration for the fabric controller fails, clear the
	NLP_REG_LOGIN_SEND flag. Conditionally call lpfc_drop_node().

	Add NLP_DROPPED guard in lpfc_issue_els_scr and lpfc_issue_els_rdf
	node_created error exit paths to prevent a double put of the
	initial reference.

	In lpfc_reg_fab_ctrl_node, move setting of NLP_REG_LOGIN_SEND
	flag after successfully taking a nodelist reference and add a
	corresponding clear in the MBX_NOT_FINISHED failure path.

Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>
---
 drivers/scsi/lpfc/lpfc_els.c     |  8 +++++---
 drivers/scsi/lpfc/lpfc_hbadisc.c | 13 +++++++++++++
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc_els.c b/drivers/scsi/lpfc/lpfc_els.c
index cb3c59ef4158..e2385ccbd9d2 100644
--- a/drivers/scsi/lpfc/lpfc_els.c
+++ b/drivers/scsi/lpfc/lpfc_els.c
@@ -3371,7 +3371,6 @@ lpfc_reg_fab_ctrl_node(struct lpfc_vport *vport, struct lpfc_nodelist *fc_ndlp)
 		goto out;
 	}
 
-	set_bit(NLP_REG_LOGIN_SEND, &fc_ndlp->nlp_flag);
 	mbox->mbox_cmpl = lpfc_mbx_cmpl_fc_reg_login;
 	mbox->ctx_ndlp = lpfc_nlp_get(fc_ndlp);
 	if (!mbox->ctx_ndlp) {
@@ -3380,9 +3379,12 @@ lpfc_reg_fab_ctrl_node(struct lpfc_vport *vport, struct lpfc_nodelist *fc_ndlp)
 	}
 
 	mbox->vport = vport;
+	set_bit(NLP_REG_LOGIN_SEND, &fc_ndlp->nlp_flag);
+
 	rc = lpfc_sli_issue_mbox(phba, mbox, MBX_NOWAIT);
 	if (rc == MBX_NOT_FINISHED) {
 		rc = -ENODEV;
+		clear_bit(NLP_REG_LOGIN_SEND, &fc_ndlp->nlp_flag);
 		lpfc_nlp_put(fc_ndlp);
 		goto out;
 	}
@@ -3618,7 +3620,7 @@ lpfc_issue_els_scr(struct lpfc_vport *vport, uint8_t retry)
 out_free_iocb:
 	lpfc_els_free_iocb(phba, elsiocb);
 out_node_created:
-	if (node_created)
+	if (node_created && !test_and_set_bit(NLP_DROPPED, &ndlp->nlp_flag))
 		lpfc_nlp_put(ndlp);
 	return 1;
 }
@@ -3918,7 +3920,7 @@ lpfc_issue_els_rdf(struct lpfc_vport *vport, uint8_t retry)
 out_free_iocb:
 	lpfc_els_free_iocb(phba, elsiocb);
 out_node_created:
-	if (node_created)
+	if (node_created && !test_and_set_bit(NLP_DROPPED, &ndlp->nlp_flag))
 		lpfc_nlp_put(ndlp);
 	return err;
 }
diff --git a/drivers/scsi/lpfc/lpfc_hbadisc.c b/drivers/scsi/lpfc/lpfc_hbadisc.c
index 57cdd669928c..af27b8960837 100644
--- a/drivers/scsi/lpfc/lpfc_hbadisc.c
+++ b/drivers/scsi/lpfc/lpfc_hbadisc.c
@@ -4451,6 +4451,19 @@ lpfc_mbx_cmpl_fc_reg_login(struct lpfc_hba *phba, LPFC_MBOXQ_t *pmb)
 		lpfc_printf_vlog(vport, KERN_ERR, LOG_TRACE_EVENT,
 				 "0933 %s: Register FC login error: 0x%x\n",
 				 __func__, mb->mbxStatus);
+
+		clear_bit(NLP_REG_LOGIN_SEND, &ndlp->nlp_flag);
+
+		/* If node is not registered with either a transport or
+		 * fw call drop node to move the node state to UNUSED,
+		 * remove the initial reference and trigger node release
+		 * when other references are removed. If registered,
+		 * don't change node state.
+		 */
+		if (!test_bit(NLP_RPI_REGISTERED, &ndlp->nlp_flag) &&
+		    !(ndlp->fc4_xpt_flags & (SCSI_XPT_REGD | NVME_XPT_REGD)))
+			lpfc_drop_node(vport, ndlp);
+
 		goto out;
 	}
 
-- 
2.38.0

