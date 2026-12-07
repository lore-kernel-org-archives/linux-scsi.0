Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796676633;
	b=5N9hf4flXcI/PM/2lwleHHDqSjiWmGespQoNUiLTNpmcwJ8obBSjs8ikzOsfc8f9jRSl
	 nZ+x4IaAOhGSRUzt2429VTe4oi4k2RqnxCNKJ8NEg1jjgoKg8D/WT2ppvyeuAl+K4YQP4
	 FQxFR69l9n4KDgbEycnw5lFV+H/FGe3CA6BPg/dApCaJeDhgqpFYopTLSWrN9Fk9g/TOD
	 AFX3AIkIocWXBGcduajJFcmXXHGEt9Q5vUnqK2+XqAnsELLMXBqEdbDp9+suuFQEkZCXY
	 QZMSd6FcHu5KS3cafUYkLmTerfsx3Kx5v59lhVVDIPu4uwSmC1s7i97OWYqTN6hWO/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676633;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=fIi6zeGVlZNbjgL5QasVMRvLL4EH+q3gx5QxUU0Qvc4=;
	b=ao6ooutjVSfcdoT7GPVcAmuikFJrtZJ4gMfbTnE5GSaMb5rCQzTsOE8heD6+fC+nm03M
	 Ow/eW3FAsiismrVH+8vlkmeb+WVmC/SUJV/r0/lRlDjdgGbp57TJ/oXeYOC7OmlIjgFM8
	 LeQsL9reecdMZUc1CordQmH2IQsrlyDsrhfIu70grNKYim6qNX/X8XOzAlq14WO2c47mS
	 Oin0plclOP7buaCL9QSpA9k+pY8e3baXDQW2H6t9KgnMpPN+IECYk4Rf6hAx69INk3j8G
	 0pYEU4+oDA4ma48f8YLl6v4c/OsbcVro0e/ghLlUVXhNhJBy8vNU7/q3q3iDL6ImTEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Yt5xMXkx;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="EEaEdf/+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA51606A31C
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 20:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EA51606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Yt5xMXkx;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EEaEdf/+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796676632;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type;
	bh=fIi6zeGVlZNbjgL5QasVMRvLL4EH+q3gx5QxUU0Qvc4=;
	b=Yt5xMXkxV9Wzob5ZE8HWya5fehEmJ4bGfMHWGsdMYLBoZUZ7ODl5KnjkwuHTJ/bX03/mOj
	W8664H2RXHcQSPQ+1WvRfI5KEINzhOnw1yAtY5gNqteusYEPROHC5AG+hjmJtzcFi2TXI3
	A+ah0x24asNQM07ArxW5K3jSjgwabSk=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-119-6_wNIjesPrS9ngI5Z1WuOw-1; Mon, 7 Dec 2026 20:50:30 +0000
X-MC-Unique: 6_wNIjesPrS9ngI5Z1WuOw-1
X-Mimecast-MFC-AGG-ID: 6_wNIjesPrS9ngI5Z1WuOw_1796676630
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921dfb7ca12so72762146d6.1
        for <linux-scsi@vger.kernel.org>; Mon, 07 Dec 2026 12:50:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796676630; cv=none;
        d=google.com; s=arc-20260327;
        b=jNxOEbEgVEKWXbo2+Etwo5yUVk3UQUsZ0lCrvmtxc5g9nDGFSvL1zYJGPdI+XLkGYC
         pG0Ut1/wAwe41TdpI7S2iD3a7XJD6yHVRauoWOFnMcj/FM/O5K4TrpzkGaHh15OVPJO5
         5j2fD1UzRXhkPg5DosGIAvKxRWAeJ0+i+VicQSCn3rpvOC0lv4IqWJd9yUheb3H1oDqD
         MVh6qVLOTXMmfN/5ttRY71mrn3g12jb1fbI0YqJnMGA5Py6ypocswdYSEs1UOpoCED+Q
         PYwsJPy8b38KBj6DlXgGRw/XQj+4TKqQtWjINevriHhYcWJBC+Lic3FJ5grxbhX7ODEx
         N0TQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=fIi6zeGVlZNbjgL5QasVMRvLL4EH+q3gx5QxUU0Qvc4=;
        fh=rTCm1lkhsXgJR4ErBR8r98guWMejV0AvMKbAM2ewuik=;
        b=BjdJyJakRWbDroVAc9GwMGxEpU8zTfI9ylPTiggF5FLgBmFcMryGKw8R/vCBRQAABR
         6Hs/5vMtRjwfl1PFgG469WjiQPG5D54Tl8aySO8p8X0QMaBPkcnEIMR9i6O5rryCzZ+v
         zBkz9IBwrF3nmhkRV2pX+cKAOqu6PphVFNO0/+mrfBl1n6AtDAasdnAOHUsF4il0rDkm
         My6lCyzx4PFhJxLdfrdeWoZJPWMaVjAiLoP/1GSII4brSXN6PZKvLf11j8sNnRvJ9WPa
         DP4WGUu7JE5bzz8RStXf7dDDlvekTpLmCc9aOfVX7mOexa70+cU9f4vZUiigOrXXsj58
         WnVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796676630; x=1797281430; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fIi6zeGVlZNbjgL5QasVMRvLL4EH+q3gx5QxUU0Qvc4=;
        b=EEaEdf/+bzc0hvEQiSrTT3JOKit7d06Ymijv7IxI26iUG/BYCBGljUFedEfP7Wqkzl
         GUiR83kkHGBsBIfW2IZVTLaSr4irxC4RgKZTtNjC0CpF8DnIryts5b7TShL0fbVUM4wR
         id7JN/x58c74hveQOG2dpS0wyuQ2+DCCiCe0Le9w+8bchnnjQNSBeYhxe5qu93EmxDkF
         RLk6yezma32b5mBdu2JsJZqF7XdKHRgW4+LwBZ9r3YE/NUuYhMwXmUblCMiHt205kQSo
         zvtzIkSbn8uV3Idpt/AcAoeYmpcN+SCfv425ta1LRWIA6w3eCv47xO6b0di+gfpD7tMS
         IKlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676630; x=1797281430;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fIi6zeGVlZNbjgL5QasVMRvLL4EH+q3gx5QxUU0Qvc4=;
        b=2WanCgscecy5DMV0ACxyvZ2IJtK4C5xio1y1ppnC1qtFMpjTEz5a3m70enCati8MmQ
         qxdG6WANHW+DJTZEKTwEIVP/3iy4Coqah93CN+qYlBlVJixhMg1TD9DWfe0z49hdE6VI
         Vx/LaAfKK3ECipiGbW6fOQbd83m39GEvF7HnCiSzs3VhR3CQvw0mBkLhT+Emr05qTOjB
         ss9HiXJ4IasTT44xbLMEmefvkdcynBeB+1Gf0izRWEAwMLSUaVAYQHn45e2lziWo3uKH
         CeyYDcxBIvonxOxZo5n4s6SfByes3NhplP5iN3nPg0AIaE1vHFmmjqwQt5aBCOWiBUMN
         Rwcg==
X-Forwarded-Encrypted: i=1; AL+hErFXvBMi3E9qivDGvBBmwrk/o+uCiNpzK2H+MidS6Tl4Ni9SETrvhi3v8rzbCAXWH8iqTXLVZ5B0sQk3@vger.kernel.org
X-Gm-Message-State: APuU4Z8bvc1hXbZUxgAZQ4UQYHLOF9e5xRFo2aeWLUpAGD4+6tgILZ09
	Bm0rNH3vJVrnGdILBjwxeJ6oWsKGy+Yd1SR6fuKqDyi/6J+TZyRlvWaXciT61NENMFTXhBCbE+G
	o+52lZ8xIYje/vbAFwiAeQKACPNYI29I4U7XXqCbg4MXn60s8iAKI6w5oabed6BcyjzQ/PntXHa
	6GCjKtirWqUYtkvAKegkp9E76k202xDy/mIaDzUA==
X-Gm-Gg: AZFdTZfql/zhJItYdCkA1qMZsv+4FDo/ob/CFwPN9vHWBqFc3JwqH7v7T/Bbka5XQ4W
	/htK+xxrRBAx33Y9ZOFII+jzVUjaZ14Xw2jRjxYxuRTnmMkGV2byxqEu2j8Dmdu4zXBBR1uIXn0
	Ydt5vs1Kg9y/I7YOqFSxbHIHpT67Y8Ym6ZRSFVv5VwiHYR7QIqiKCBtxAYXg==
X-Received: by 2002:ac8:6101:0:b0:535:d4d8:eec2 with SMTP id d75a77b69052e-55e384a2e1cmr180413581cf.4.1796676629779;
        Mon, 07 Dec 2026 12:50:29 -0800 (PST)
X-Received: by 2002:ac8:6101:0:b0:535:d4d8:eec2 with SMTP id
 d75a77b69052e-55e384a2e1cmr180413291cf.4.1796676629200; Mon, 07 Dec 2026
 12:50:29 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Paul Ely <paely@redhat.com>
Date: Mon, 7 Dec 2026 15:50:18 -0500
X-Gm-Features: Aa3M54ouolyBmdYIRWHf1InVP5f16Qhhkx2Bz7rK34yrc5g0rU_0NckKsuWX6Yc
Message-ID: <CA+dkvxQ7t52q5iyRd=uLrQrP+7paGY=6GQq48O2gOJGKUXHWyg@mail.gmail.com>
Subject: Re: [PATCH] scsi: lpfc: Put Fabric Controller ndlp initial kref only
 in UNUSED state
To: Seiji Nishikawa <snishika@redhat.com>, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mkp@kernel.org, 
	James.Bottomley@hansenpartnership.com, 
	"nigel.kirkland@broadcom.com" <Nigel.Kirkland@broadcom.com>
Content-Type: text/plain; charset="UTF-8"

From: Seiji Nishikawa <snishika@redhat.com>
To: Justin Tee <justin.tee@broadcom.com>, Paul Ely <paul.ely@broadcom.com>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
"Martin K. Petersen" <mkp@kernel.org>,
linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
Seiji Nishikawa <snishika@redhat.com>
Subject: [PATCH] scsi: lpfc: Put Fabric Controller ndlp initial kref
only in UNUSED state
Date: Mon, 30 Nov 2026 16:34:09 +0900 [thread overview]
Message-ID: <20261130073409.232816-1-snishika@redhat.com> (raw)

lpfc_dev_loss_tmo_callbk() crashes with a NULL pointer dereference on
the Fabric Controller ndlp (DID xfffffd) when dev_loss_tmo expires 30
seconds after a link down. The ndlp was already freed right after the
link down:

0279 lpfc_nlp_release: ndlp: xXXXXXXXXXXXXXXXX did fffffd refcnt:0 rpi:3
**** lpfc_rport_invalid: Null vport on ndlp xXXXXXXXXXXXXXXXX, DID
xfffffd rport xXXXXXXXXXXXXXXXX SID xffffffff
BUG: kernel NULL pointer dereference, address: 0000000000000000
...
RIP: 0010:lpfc_dev_loss_tmo_callbk+0x54/0x5c0 [lpfc]

The ndlp is freed early because it has one reference less than it
should before the link goes down. On a port that does not crash, the
Fabric Controller ndlp has nlp_flag x80000000 and refcnt 3 at rport
unregister:

0211 DSM in event xc on NPort xfffffd in state 6 rpi x3 Data: x80000000 x5
3184 rport unregister xfffffd, rport xXXXXXXXXXXXXXXXX xptflg x2 refcnt 3

On the port that crashes, it has nlp_flag x80010000 and refcnt 2. Bit
x10000 is NLP_DROPPED, which means the initial reference was put:

0211 DSM in event xc on NPort xfffffd in state 6 rpi x3 Data: x80010000 x5
3184 rport unregister xfffffd, rport xXXXXXXXXXXXXXXXX xptflg x2 refcnt 2

Commit 0b8b15a0b74d ("scsi: lpfc: Modify kref handling for Fabric
Controller ndlps") added a put of the initial reference of the Fabric
Controller ndlp in lpfc_cmpl_els_disc_cmd():

        if ((cmd == ELS_CMD_SCR || cmd == ELS_CMD_RDF) &&
            !(ndlp->fc4_xpt_flags & SCSI_XPT_REGD) &&
            !test_and_set_bit(NLP_DROPPED, &ndlp->nlp_flag))
                lpfc_nlp_put(ndlp);

Its commit message says this is for an ndlp that remains in UNUSED
state, but the code does not check the ndlp state. It runs when an ELS
discovery cmd completes with an error and SCSI_XPT_REGD is not set. But
SCSI_XPT_REGD is not set while the REG_LOGIN issued by
lpfc_reg_fab_ctrl_node() has not finished. If the ELS discovery cmd
fails during that time, the initial reference is put on an ndlp that is
in use.

This is not the problem fixed by commit 8dbdaf88f4b9 ("scsi: lpfc:
Update correct ndlp refcnt when rejecting an unsolicited PLOGI"). The
crash happens with and without that commit.

Put the initial reference only when the ndlp is in UNUSED state.

Fixes: 0b8b15a0b74d ("scsi: lpfc: Modify kref handling for Fabric
Controller ndlps")
Assisted-by: LLM
Signed-off-by: Seiji Nishikawa <snishika@redhat.com>
---
 drivers/scsi/lpfc/lpfc_els.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc_els.c b/drivers/scsi/lpfc/lpfc_els.c
index 804aa7509b69..b1c0e23e6271 100644
--- a/drivers/scsi/lpfc/lpfc_els.c
+++ b/drivers/scsi/lpfc/lpfc_els.c
@@ -3491,10 +3491,12 @@ lpfc_cmpl_els_disc_cmd(struct lpfc_hba *phba,
struct lpfc_iocbq *cmdiocb,
  ulp_status, ulp_word4);

  /* In the case where the ELS cmd completes with an error and
- * the node does not have RPI registered, the node is
- * outstanding and should put its initial reference.
+ * the node is in UNUSED state and not registered with the
+ * SCSI transport, the node is not in use, so put its initial
+ * reference.
  */
  if ((cmd == ELS_CMD_SCR || cmd == ELS_CMD_RDF) &&
+    ndlp->nlp_state == NLP_STE_UNUSED_NODE &&
     !(ndlp->fc4_xpt_flags & SCSI_XPT_REGD) &&
     !test_and_set_bit(NLP_DROPPED, &ndlp->nlp_flag))
  lpfc_nlp_put(ndlp);

Seiji,
How was this uncovered and how did you test the fix? This has been an
area of focus for Broadcom and I need to test it.

Thanks
Paul
