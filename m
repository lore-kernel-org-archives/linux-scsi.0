Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203123;
	b=uQaCf3aLmuTFNExF6GLGfx8yB5z/7mug24JpGYyG3P6FR5QK20wtVJ3fE4kD8EsQggwO
	 RVoDOhXNXSnf4BUS5gOm7m+KBlR1x4mc5e07covjN3SWssgTFZYMAWUgBHN0+uUaaIJxH
	 gyfVUpaHOUtGvCgzZ9ypiC1mu0HTZ8h+lIv/mt/PN5GYZje6BxiCiMZie2DFdS6UzQzyG
	 WwWi8iZyp+TPoFOrxTKA/85T+M4E9e66hK+VfZRsQ3qNtVVMu6S1Ngql3DP1+7gQxX35/
	 2H3GJV8cdsVO8033LDQCSxuYcN3WasBMDSrqpHxfbJ6W8lpUR19wyyPU6PPBbN0IldQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AlogkJ9426FrNxOUK1W47zcbZWYzOJhPJZDzsP3Krfg=;
	b=Rij8MdOU4sxOaikM7cm/STdJmqTBvJ5BGewZnre60+thUNu2WmbII8A/eaRWbYSYNy7n
	 7UZXD/ZazaQBzaHMiCG1EjrAaHqfuW32nyOwaRhXuaauCEVu+8bYEpvC0hK1VaxRVDdFZ
	 I91v/8lWUGlBdS/O1IuGEMM56XEznVN6Q4mb6ncypscSL4te9YJXl1gSR7kkMz3YjjaGW
	 zQfaBRxvTAt9XF3RnW5PSt016ZiQmlUxcJdAjIuYI6VLQ3oobfedaXNrUh71vje6rpMhe
	 yyu1e8kcdA2oabFcNyOIAdnVMYkq36vrdSAe943utUno5812nLcx9OzM1GOH2QxfoMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PfHWU+se;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9E3606A32C
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE9E3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PfHWU+se
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso432365eec.1
        for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 15:05:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203122; x=1797807922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AlogkJ9426FrNxOUK1W47zcbZWYzOJhPJZDzsP3Krfg=;
        b=PfHWU+seRt02LnMBFSMrQBqWwbmzTPItHV8zyNW1U1c4JBVuMOdEQUJzxVnpkOVYzJ
         9pXrfxpTk48FhTzbgGRHLo1pzQriG6mpB14Rsu4E6Yp9G93R0lkLmJseBGLCbTTyXe5P
         xKeEUl7aKKY0RjE2AMhFN93P98IknCpLNcBleH01LFm8txPypVZEPuPZayHLalRfYN6n
         +NBqxKTbBOsysl8nBAF2IZjwul0xRlKDHsMafeS2Qv7PBQDZ07fYRHZc5jlJtDtlbOJy
         +U5J7R6LlvCJX8yS3QS2Mow4Kiykmz10xMfWECUbPBDcI20ogN3fjpb5vG1+PY2jBbH4
         BOVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203122; x=1797807922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AlogkJ9426FrNxOUK1W47zcbZWYzOJhPJZDzsP3Krfg=;
        b=A8uOoa2+H34iaIbIBQvgnHoGPyaSuomRno4kdRGsfIJy2gsFz/qut5IyvAJKCBaqhx
         e5lrrSkPP6E4v80DTT8Fcebd3Q83KrQWSAe9zgy3ONkBSxQbWyu028RwQ9lgi9qWy9v7
         nAgClvUIGmj1gtEnp1YvfOlI4h4Awhcz9c7knnLorS/4Mfwb1FnQxBapapF5ctgZ/djH
         uwjvvpyURNC/aJQLK485KTTd4DPt8+BhRTYIum9r2n+2D1cRel1szDiOyvYYRovIbiZj
         Z6ELfF1EwPBTKElGJJMtIJ0sAq+vLjZAVHzkjC7RyYevChxSzRUWuYnKY5VGU8L5MZe3
         08Mg==
X-Gm-Message-State: AB4q+uHQpm1CL0VIpsmEFBqS6pM+Ii37sRdRpeszDWbU0Tqspfagy3RQ
	urkuEXk32kD2Bg7Zco8uGwBUU/X8J+FB9efNg2HTkY9BFKIiJGvbDVK93QSL6Q==
X-Gm-Gg: AZFdTZfHwXfVNeCMUU4+tBfPREeLVGGe3FhgrbgCDcYPeRCooafIUNNqJJ9G9wDcREG
	xd/5HQVXfM1M+ofvE0SVUuWdGsPt7h9tyK3CwBtEujfwmFDXdvdusb7wWjYLEL7olVMnOLvF2Bl
	ekHWCiKEqhzPjdLoUvDnwNd3jqEhxu0OFd60zgt62QjiAIcJGXDdelhOozobcOGsMjsQkiVnkdg
	wfU/zJ4Psw53T4yxLvBDH6MGFNtQ1VIb7l6BdlHIC7jFFktS6rrI60Jc74dYlCUPEYOo+QadI0W
	zEZvosmJV2MR9rZi8nz1s1+3aau7cPm5lMfAO7/IsjHEM5SmPfT/vy+lM0Hsy+xkwhNoOrHzRXY
	GII2V4VJtgv6FG2zEGGQiEyqH+gsEddGTcXgnvK2YfY6VCa6teDV2I3OIqB0rIXKLHnceAJFdeT
	MlrgkJ48Yj828BH3rpczQd+MOGSfEi4eKG1TYg4SfimYjcZkdaVK122Mtgu1T8J0c/Qc4d+Brq0
	owqx7gt8Zxj0Q8kGVclGqQTgStaf3HymB6ZiVmDMdQfhFRgn7jrxuTD7KoUJbZy1SHENIplJGLa
	yJf7bPHIzps7Noey/lj6AvvHmgXkeDj+92IqtmaQKX0vC+FNZSrv3PMbx0XUpnEGNxfWiX+NUvG
	k3MONFdxR8QM8vkWcpUGYJERAnsQjHUHLOw==
X-Received: by 2002:a05:7300:4346:b0:386:9ffb:33b4 with SMTP id 5a478bee46e88-389fc98c7c6mr5804742eec.33.1797203121639;
        Sun, 13 Dec 2026 15:05:21 -0800 (PST)
Received: from dhcp-10-231-55-133.dhcp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm25873961eec.4.2026.12.13.15.05.20
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 13 Dec 2026 15:05:21 -0800 (PST)
From: Nigel Kirkland <nkirkland2304@gmail.com>
To: linux-scsi@vger.kernel.org
Cc: jsmart833426@gmail.com,
	paul.ely@broadcom.com,
	nigel.kirkland@broadcom.com,
	nkirkland2304@gmail.com
Subject: [PATCH 09/16] lpfc: Improve locking in lpfc_els_abort error exit path
Date: Sun, 13 Dec 2026 15:30:15 -0800
Message-Id: <20261213233022.89178-10-nkirkland2304@gmail.com>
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

        Enhance lock protection in an lpfc_els_abort error path when
	removing an iocb from txcmplq during unload.

Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>
---
 drivers/scsi/lpfc/lpfc_nportdisc.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/lpfc/lpfc_nportdisc.c b/drivers/scsi/lpfc/lpfc_nportdisc.c
index 7d53d3c88aa7..45758a39727b 100644
--- a/drivers/scsi/lpfc/lpfc_nportdisc.c
+++ b/drivers/scsi/lpfc/lpfc_nportdisc.c
@@ -271,7 +271,6 @@ lpfc_els_abort(struct lpfc_hba *phba, struct lpfc_nodelist *ndlp)
 		spin_lock_irq(&phba->hbalock);
 		list_del_init(&iocb->dlist);
 		retval = lpfc_sli_issue_abort_iotag(phba, pring, iocb, NULL);
-		spin_unlock_irq(&phba->hbalock);
 
 		/* An abort that fails here is just cancelled when the driver is
 		 * going offline.  However, if the abort failure is because the
@@ -280,9 +279,17 @@ lpfc_els_abort(struct lpfc_hba *phba, struct lpfc_nodelist *ndlp)
 		 */
 		if (test_bit(FC_UNLOADING, &phba->pport->load_flag) &&
 		    retval && retval != IOCB_ABORTING) {
+			if (phba->sli_rev == LPFC_SLI_REV4)
+				spin_lock(&pring->ring_lock);
 			list_del_init(&iocb->list);
+			if (iocb->cmd_flag & LPFC_IO_ON_TXCMPLQ)
+				pring->txcmplq_cnt--;
+			iocb->cmd_flag &= ~LPFC_IO_ON_TXCMPLQ;
 			list_add_tail(&iocb->list, &drv_cmpl_list);
+			if (phba->sli_rev == LPFC_SLI_REV4)
+				spin_unlock(&pring->ring_lock);
 		}
+		spin_unlock_irq(&phba->hbalock);
 	}
 
 	lpfc_sli_cancel_iocbs(phba, &drv_cmpl_list, IOSTAT_LOCAL_REJECT,
-- 
2.38.0

