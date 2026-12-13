Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203121;
	b=4Iia2/t0AaCUd0S/P61NsCkGjPMPxTVUyn70I1LSmYj02jYpoM9JxFZ/Bc4+ynl2+Lgs
	 0Cs9ywEb8p0NRSoiGH56crYBtnoYbspC1R3kfyEdjv/XA5KIvuuVuuY7iiTkoloIW17Gd
	 uqe5KGeuRtawpl3J5d7AcaNsR5UnYAonA4RuN/+kbEA6I5lCOesO0XNOjKKLkFsfHeC/u
	 /72Ag47BjVoFS08bD1U0Rk9+K55ijlcNEhMX1GFviBNr4iDaknGhqGBUbb2ymy5apeJ++
	 ywKjbdTAnMJ8NTJKMOo1BT1cklazOdewUebu6VJA5wxQoGo8vTReZYCUTP3F4SHBvAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8CLFWhc94uHkT9UCSV41wdOIf0nVIunXHcpNYAfFsjc=;
	b=tGxn7Oa0QWTU7PxdpNzqmYZSPPFSmMn3L4HkYLiQyWmIAwxPUwRTqOXgahQqOqgQlJp0
	 EbNhuMNfYDWeIArkvlXFUv6OF7NWlG32h3GpPTjN/j/TJwjyb7+isuADZR4T4xNc+F4m+
	 uCOQ/1cv8VDKWgJR3XIJ75hhji91PUIRpFBxn1he5CCcuPykdZ/i8Q/giKsLH2i5EtHts
	 uBi7HdbQrhYnmBimW/umUuFIKXDq8W6hiDKCPPwfVzFeJNRaVxNN+HXsvXfRF7kQACVj6
	 KXkTj73L6rVeTbns1h82w0YlG5P4yKdIb9mh6Gf8djTkut7F8cepVowSXOU/Nzr9/9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtmPSC7k;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E341606A339
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E341606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtmPSC7k
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386bd881d39so5969273eec.1
        for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 15:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203121; x=1797807921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8CLFWhc94uHkT9UCSV41wdOIf0nVIunXHcpNYAfFsjc=;
        b=vtmPSC7krOfcrQJWbHumd+kS4kK5JvRyoVKnFeX73XcG4oWvmtAW+Jzj8E08L6OUXv
         pwQP09vlaYKTS9VNIOp1olW6lNt5gvPZsJpKlUzi21dy4ZDZZOA88/ywp3RGEgxb46Ag
         fmNk1evf0uvQZDjUjUL50fKQ+v20OQTr7MLWR7H2ieybo1aPRXtip3DfA6BtwJpFQ4gY
         hJqPci9cLBfA6e4NU9OPQfhjV63GNo0iZ8DkFYCnKUtx+hhDow8V6D9yl7Z0HqWREcOH
         4bEv6KdXEiH9k3JThJKLl/i92IcQdId1mJyr4H9UNOgO0O9eJ0LzRRNEq/JTyWgBXWOh
         PB/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203121; x=1797807921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8CLFWhc94uHkT9UCSV41wdOIf0nVIunXHcpNYAfFsjc=;
        b=krivwYIKYw77MFOIagautxwyc6PTDT9H2D1eMZ5QknVMY/dxP5yzfTK04wT5yCAAta
         o7zdXBW9+1WiiG4unVhRiGhRuQSLu+LURhlJkRZBXpftPP6y50NnDMsB7lwueAOOUcjK
         92poLPegj1LOByIHLni0TLYB/FWnNYvVlfz1GOwwurPYIYNSdXwJfM04qTRCn4vi8cxw
         qnQqtc8EKqhGN3EUFucC05jPbjvMk+3NzNGU1GaQ7qhhg4T8+EgNXy45NAf8EEtTMtNe
         w3rwup+qnw1Oe+jdUNkUpYm/NdGDYQp3v2QNrTvW+UCAZ7KRfXr3snYUeFPj4XJ5XYd9
         iCug==
X-Gm-Message-State: AB4q+uEZLjl6caVEvkWHhoD0v5AUodAOs90Czwj/jFGmARFQnboq7u7c
	cEFNGC67KhKEpQXd5O6uoj48KdJTERV/67hkZ50tI66yk+IScX/P55Q0+72zUA==
X-Gm-Gg: AZFdTZc13S8IDe4KEpw68A3qvTgMc549zyt+0TnknrvTIlV7hFKNvw8M3D3isGZN9Ue
	moHlZTA6nlwyAqkecIti6YDMKu63WgN6JfF9Oi6eZvYaQZ6r9MhFU7ewO0W7W0cuJh6gCvTqzPZ
	doToy9a0vKGmYZLX96Nxklnn3vvokEN2GMUgrWdgHh1CPXD8Zkp5vdXAPTzXbQsuP99w8/5bmsO
	HHedell2QQDyswh4+4y+pXWz9COHlvAbDtz1/sBRdhj9TX1EBLA3/WmgKglTs81IRB5WAeL2/G4
	UyM31PIUmVJWCdGen4Ud+BDFcaqnKiLa4o+35t1/63MmHj0M+ikK9mV9tTtxYE6XBqEGda/SzVs
	cKib39M6nRpIMFQSNd5SM3SVpZeMT7BUD3EfQFun9AhUM35jtlrRpdoXx3x5gyaKnOExXv3RhZo
	NcALL55aQn4q22c25Jpe5X7vg4ki/Rf51puNV0pCbMyf6fElG52JzYZmH2UTJOjB/CoioLcNDNZ
	UKL1FAfWYIYvvgePmEM21e62hBZrlCSh8dq1YAv7qSboF0kfnW1NBxg8FvuaOcsXruwi4EX0k8Q
	G/1DOfGldlE5/r7pqAbSeNdMCtCzGhIgbsGnj0dc0SLfbvivC5hx4xxX/91p7QBTmneRH92d8nY
	rCWj478Lhy/hF
X-Received: by 2002:a05:7300:2d04:b0:386:a0c0:5e59 with SMTP id 5a478bee46e88-389fc938f73mr5823731eec.20.1797203120703;
        Sun, 13 Dec 2026 15:05:20 -0800 (PST)
Received: from dhcp-10-231-55-133.dhcp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm25873961eec.4.2026.12.13.15.05.19
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 13 Dec 2026 15:05:20 -0800 (PST)
From: Nigel Kirkland <nkirkland2304@gmail.com>
To: linux-scsi@vger.kernel.org
Cc: jsmart833426@gmail.com,
	paul.ely@broadcom.com,
	nigel.kirkland@broadcom.com,
	nkirkland2304@gmail.com
Subject: [PATCH 08/16] lpfc: Prevent refcnt leakage via lpfc_els_rsp_rls_acc error exit
Date: Sun, 13 Dec 2026 15:30:14 -0800
Message-Id: <20261213233022.89178-9-nkirkland2304@gmail.com>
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

        Add release of a nodelist reference in an early error
	exit path from lpfc_els_rsp_rls_acc after a mailbox
	command failure.

Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>
---
 drivers/scsi/lpfc/lpfc_els.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/scsi/lpfc/lpfc_els.c b/drivers/scsi/lpfc/lpfc_els.c
index fe65e7322e26..19e1334a3fb6 100644
--- a/drivers/scsi/lpfc/lpfc_els.c
+++ b/drivers/scsi/lpfc/lpfc_els.c
@@ -8763,6 +8763,8 @@ lpfc_els_rsp_rls_acc(struct lpfc_hba *phba, LPFC_MBOXQ_t *pmb)
 
 	if (mb->mbxStatus) {
 		mempool_free(pmb, phba->mbox_mem_pool);
+		/* Decrement reference held for previous mbox command */
+		lpfc_nlp_put(ndlp);
 		return;
 	}
 
-- 
2.38.0

