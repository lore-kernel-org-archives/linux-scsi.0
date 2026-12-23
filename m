Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028468;
	b=XlrZkofvnQsnQCtF8XQtvcOPVWfdWv94+9VIefdWFKc6wejsng0h15BR3Hq8R66lgBRh
	 AJefTonXclw66J3KZSY75qrle7spdJz2d4+RUfZu8TpwqqnlKdAMkeF0VOHg7ZdhT0awO
	 ib8Oi3oJ2cQI8+60dakNKw4xVfHSiuSv20defJFZphjmvZgnr8umMZJoAEBrrgRjrxnEj
	 21X4Ft5712zezVmcjLOGPiM/ZkMqx3ZeS/rxWPYQAfVQBGk2QJVyxkzxmKzj4Ebjww+4Y
	 W/h/IOkrKiCNYeGlmjdz8IqzWqzZt1bYuH2xw/MErtabVLIRQUR/QtlMgM0+jAQ8GvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=ClHSe2RmoUm3a4tWOqnfUy/ELpkxDVQKbr97QTXTpko=;
	b=Cwj2+uQw82gAeH/gJPvBnB1P3SNVA+Lx4WMKGzMy70owHcn9GHDkhLkubYslWGRqUOlh
	 VpC4ohfVNrqaA4E5ypy52hCQXWtw2y+LrVbEqrlTBZExAjYNL/pNRJDhAo7Zc+NhV+BBB
	 NuD9MH30HUJgaqo/mYYhg9kJLUuoDkNAQyvOV0s/1wCqYOuJyaCXo/yXY0mbetcZg922s
	 gTnGsOfDr9CyIlBz+dSkvXhtFwO/8pEBZ7+frYTz2AY12sBXEzYdRNSvpKK0ut/XrhWYl
	 x819jdMqz8kCe5PEgfSMeqVkHoOfKzvse7TKr9D34y9xPdSe32stqwZ4qTy5coJ67RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gU3+28bR;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A6E606A333
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 12:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4A6E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gU3+28bR
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38d01d7e090so1122380eec.1
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 04:21:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798028467; x=1798633267; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ClHSe2RmoUm3a4tWOqnfUy/ELpkxDVQKbr97QTXTpko=;
        b=gU3+28bRSBiXlUdofMkpJ1s+bjG3pQy/ZpHBj1uTA6utEnWeKmR78zEpJ8XmEOLnft
         RouafraxRlnPdewlzCWlsUQxEu3htX98r6Ze3uIS+k7zBgx/jex40qfgv1yTycJ67/So
         X02lbg6gHdKNvLOSLlhUZyNsM5hZr+Vh2mE7PFDcMzw0eeGnReoKXReEwrOI4ETWKJMy
         rbYT/ljvQTFhxAynEv2d5+hIC4UF7a79oH6yvi+03iVbTyMcx9g0V+gCYoX7vltyBiDD
         yVL+rHLnhyhK9lYw08mngyWZQPWtTnQnmp6PwM0plb4wbOcXvIJdygqaUgJnsYVuejp1
         cwOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028467; x=1798633267;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ClHSe2RmoUm3a4tWOqnfUy/ELpkxDVQKbr97QTXTpko=;
        b=xbWtc3uAJIWZPVrLU5s4G5tJkdHlLOJc/+K13n6LWFJU79qV2wW4amaiurUJqZz6jv
         IIzOjktAQL4/aTL0i5aW5bLokmCzmMumO68LnMvFTfaS6bGO+IXlVHNwJxsDJIOIUCR1
         4zeVl1Vz+Zj1iDgUMjKm6Oz1P/ZQLmMy8hivbVsnAINEQbLl2yUMZzjYpFcQp5X/pYbY
         ua8/dGyyVTdEwLMfxHGpQbThi9qOUrsCecWG7HQWs3T2UJNSrZXlUyg/bY/L4ZZpmKW1
         88YVN4I4sVmSjCtGeSfLXFqeiA9kTFMsmk8dBEqZmg6JwEIwaIY7EwzF7HwVr68k+m1+
         31+w==
X-Gm-Message-State: AB4q+uE9nNyb7djyQMO1nFN8hY35eMqJciGxAoLbXZgNPBavqFP6EKzv
	tJVUFt+k5ck4kGRMXmZZ7Y0bRADHhqeAxRem9SE8iQ2913zv0xKCrvbJIDx6fXU1
X-Gm-Gg: AZFdTZf5z5XkVt2CdzYrACRfpiaOA5g2XfmwYtz/Dr1ZowLdfmhrxr+dMyodAcj4r16
	1dznIjJqEN2KITieEz3M+bjlA/ox8j3QFEeHdxs2PHbE7MmaAgqAQmLXqY2xG7wYjNc98D4SNE0
	NYb07P+T9H3QZ4jqaY0JyYAMA+HZfnTgiG7tS0q8dgEypJxEwXYXFVX0JYbUA3qT5InR11gpHtU
	vwket4hIhgz/r7p+hCFzeyWORMcHJzfHRWRqviispMqcUUnx2bjz8KRkcjR0G37E+4lxB9repJP
	fyoe7Jv3xjxGYrpW30FYiAdMLKsyAVqMCtpy8uO7xFGD/zKjMwcQfe2VnjJvH0sescHEJBTQzKd
	RJPH0x1PpED7WCbcS4SfJW8Jk+sJHCMctAzL6hMIFIeobRhjSu1C0w9GaPEEThJktluYtquB19Q
	0ZCOW6DvmHi9nMSUJ2cR/g1gLbEng4MLgUENmfJDPrDCRoa4GYGDXKDZQNKF5kv5U1FoYnXccQL
	Cyoy+QP3amvonKky0FZR56qKD0NOYmsINvX+IRrqLT1F3cGRh5xtDrzflCuJE4whCBB7jfeRQxC
	HpDN0Tfl2+aPNR5ReFi3gY3281oc9ri9EdhIyMDogffT/++/V5FdkkyoSbX17MfTMssIufvTaTx
	9W5O3vx4=
X-Received: by 2002:a05:7301:2f85:b0:38a:9ce4:6c9 with SMTP id 5a478bee46e88-38b27905209mr8424379eec.8.1798028466629;
        Wed, 23 Dec 2026 04:21:06 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm52563992eec.24.2026.12.23.04.21.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:06 -0800 (PST)
Subject: [PATCH v2] scsi: qla2xxx: Fix exlogin and exchoffld buffer leak on
 probe failure
From: Alex Guo <alexguo1023@gmail.com>
To: Nilesh Javali <njavali@marvell.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 12:21:01 +0000
Message-ID: <179802846198.3382539.8475642148344961405@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

ha->exlogin_buf and ha->exchoffld_buf are DMA-coherent buffers that
qla2x00_setup_chip() allocates and hands to the firmware.
qla2x00_remove_one() frees them explicitly, but qla2x00_mem_free(), used
by the probe failure path and by qla2x00_disable_board_on_pci_error(),
does not.

If probe fails after the buffers were set up (for example
qla2x00_init_rings() fails, the DPC thread cannot be created or
scsi_add_host() fails), they are leaked when ha is freed. The same
happens after a PCI error disabled the board, because
qla2x00_remove_one() then returns before its own frees.

Free both buffers in qla2x00_mem_free(). Both helpers do nothing when the
buffer is not allocated, so the existing calls in qla2x00_remove_one()
stay valid.

On the probe failure path the firmware may still be running with these
buffers, so reset the chip before they are freed. Do not use
qla2x00_try_to_stop_firmware() for this: it does nothing while fw_started
is clear, and that flag is only set in qla2x00_init_rings(), after the
buffers were given to the firmware.

Fixes: b0d6cabd355a ("qla2xxx: Enable Extended Logins support")
Fixes: 2f56a7f1b5d8 ("qla2xxx: Enable Exchange offload support.")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Reset the chip on the probe failure path before the buffers are freed
      (Sashiko review).
    - Change the subject to match.
    - v1: https://lore.kernel.org/r/179801277967.3145053.8155719947455161012@gmail.com
    
    The reset is only done when one of the two buffers is allocated, so other
    probe failures behave as before. It comes before qla2x00_free_device(),
    which disables the interrupts again, as reset_chip() can enable them on
    ISP81xx. qla2x00_remove_one() resets or stops the chip before
    qla2x00_free_device() in the same way.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/qla2xxx/qla_os.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/scsi/qla2xxx/qla_os.c b/drivers/scsi/qla2xxx/qla_os.c
index 3c412c7fb6fe..367ec25b4d3d 100644
--- a/drivers/scsi/qla2xxx/qla_os.c
+++ b/drivers/scsi/qla2xxx/qla_os.c
@@ -3755,6 +3755,15 @@ qla2x00_probe_one(struct pci_dev *pdev, const struct pci_device_id *id)
 		kthread_stop(t);
 	}
 
+	/*
+	 * The firmware may be running and using these buffers. Reset the
+	 * chip before qla2x00_mem_free() frees them.
+	 */
+	if (ha->exlogin_buf || ha->exchoffld_buf) {
+		ha->isp_ops->reset_chip(base_vha);
+		QLA_FW_STOPPED(ha);
+	}
+
 	qla2x00_free_device(base_vha);
 	scsi_host_put(base_vha->host);
 	/*
@@ -5038,6 +5047,8 @@ static void
 qla2x00_mem_free(struct qla_hw_data *ha)
 {
 	qla2x00_free_fw_dump(ha);
+	qla2x00_free_exlogin_buffer(ha);
+	qla2x00_free_exchoffld_buffer(ha);
 
 	if (ha->mctp_dump)
 		dma_free_coherent(&ha->pdev->dev, MCTP_DUMP_SIZE, ha->mctp_dump,
-- 
2.43.0

