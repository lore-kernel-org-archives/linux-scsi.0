Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012790;
	b=UuzF4iw7Gdh5tTvrr1SICBDj5zpkwyZJlTM1dqvQxXbVh2+dbUpl5ASbqYk6G9tDzCEg
	 okKNCQZ4lbmxmf/EOL2A4SGWmgYeQFS1TQOxqS1b81qPgew4dB1hg6BUtKfzktFB1dTBi
	 /BZMpK6lpYwAKybrRM93XlLuWIJ7H2avTQcj913nOkgHNX1FvCqRsFrfWL6v4mcV6+Sha
	 yAxD1k3RdaTAfXvtnNRD4b66r738fvZMPAGR0XOxBl1RM9BC4wgqLbq18MWkUWDSkQ1td
	 M4xN6WNiY0GqZHfCLmt/mKRUX/E6uBKwuOlSlhC+HOuXUsZAurcN2JctCao/2Umzj0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=MfXcQL6uxE8ezJzKz+IcYO4bvsBU+W+ekJ9kT0WSCqs=;
	b=Js23xeH1EkUJKAACV8ZDOmfxQtarjlwWnhBFj2X8Fl6AYPDp4iPGh9zWjFZsyAEaKliY
	 uD2hjraHEpmVmoAxLYI80kbnRajJVEUNbzoU7SwfnQWC9Xh58BbEKW/82cjcZrc/cVyik
	 m8fsSj4B/HasvMCvWUepMn1pbr9vQqUYPSsAZArAbW/yqfkiUCalbFy5wmQCix9Uw9mp7
	 yi4br2DXQWXKt8YfW0W/AL4rgKdbQi7SW+M2RT2PhyOfVANfXTJs/64niLZy5HlS/kqnd
	 I28A0Il4rai5JGC76PvZz8VX+oMsWE44jv2f678ikzZ1qDk3wtyNz4ZjbEYIAyOvATA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtCoNP7F;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF2DA606A33A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 07:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF2DA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtCoNP7F
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-15ea896ddc8so2018160c88.0
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 23:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012789; x=1798617589; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MfXcQL6uxE8ezJzKz+IcYO4bvsBU+W+ekJ9kT0WSCqs=;
        b=xtCoNP7FjDCwDepQrU/FAaDv6zJoQwKbIbAtyuEB89jTytWXwFwm/aDrWoopCqs+CT
         OmkwEFiBDl0ktbEGri/xs5bicBCRNBDb1TSvSvnqi8N4LyYda6bzsx3gh2EcvT4KPIvC
         Vjz9z0aw9xEeDe+mNaWqGsLW2QHu1Cekg05ICTmY1mDDQuQugX6FzkOLirtc4kCbLsrg
         GVDUAoNagPIZDW5hhl8rB2irfQF6S1oPoCHKyIwPWHUu2xv5R0XfCdYWCSsop46xdGCz
         DtmmrUbRgLR6m0N1E2NzCTjveaMJWso4yfKiqLDe1elid12dHqZpsSnvd1QY/iareTDT
         p+Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012789; x=1798617589;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MfXcQL6uxE8ezJzKz+IcYO4bvsBU+W+ekJ9kT0WSCqs=;
        b=pMN/1onbhrsc+Oat4KAzwjajcZpDG/5osSaHL3hR5+zS6qw/uz9RvNW0kE01WbfCoF
         AwLgjQKCvw4bDdU25MFxrIGiMzY3+9YBysXYgSU/j1jDWM4SkG1KKNIvZ6yRgf1tXEwp
         eWLIKrI8tkmOsG1sflD5/yErhHhsqZwChqhHkJ9j9T0eX8k+kTdt8Djqs+WvGFzzvkTv
         x17kQKrT6Zqz+jYACKwz2UkH3KKiRONHizyFKD5Z45F0lc2UcqOQ4mm0MPt0QKP7T/7Z
         bkdnT0AfLqSfgrtaNhLSi4q+pPLMpyNXROMswr4bhi9CsGBGhv0Pjtg/5sCTVP3Y7GCJ
         y11w==
X-Gm-Message-State: AB4q+uF9Pji3Ass/K+pFpBfloUb5sosWmNJrkBIBUl8YhIZPr39lb5WQ
	16xxj6de2b2YepRvN+zMdCkkS133Ijuo62CiA4fk+ESZYV+Tr0Ol8sYU6eu/KQ==
X-Gm-Gg: AZFdTZeJh53aTwao09bcEuBd3+iSMi4CTEzXCL5xSONhwdV7uS3VWKyYxedbPF1lGea
	K+KVNTIX2B+GmrPUIO6h+5DefFKfBXzs8w/2w0jTj/rsuN5B3sm5u5Ih5ALs5EyusDfFVEF/gOC
	i6zJO8ido0gJK/o/u0y/kTlsQEab1gr0HFtlIMNIF0fiaGg4+6+O4q/M2FPQFw87Vpj3JIuGnl+
	t9g0n6Uo+tGeaBGBTi22b8OwY9QKgnU9aeDZQIMlAfYQ0XB1hYO2evjQXt/O73lAiwZVtXPcv+T
	dU9TGddGLppMCrX+SnMNlW/z3XJZVa6JwdSPCgHH8TNrjwGDG9wcPBP+xz0DNeVkkyLfWc8e0BX
	VMo6c92Hpm6rRr/Mg5BNeeRWaMp0zGseCgecnmt+iiwY16fANPWeILGJ6f1ZaPEU9uiJRcH+jz3
	q0oXOjK1dGbI6DGWMyTc42S3ynFkRM8EMkcO2q9FNAI0MB+SUJu/MJQfFs8/LnmkNLupBHjRPq2
	K8IvO6wde5dwuTeSiCygfMeUdpRwqnw47IycC6A5Le81/ei6TO/5ci/rFvVEtnz3XTZnrzw3Tzk
	MFBzt/DDV9RlPs0lgnLg9mJGCPvuS3OOU+cASIwrSmIS35SVuRBGFE61jF1b+A==
X-Received: by 2002:a05:7300:3082:b0:38d:ee1:4198 with SMTP id 5a478bee46e88-38d0ee1461bmr1358651eec.22.1798012788878;
        Tue, 22 Dec 2026 23:59:48 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm42837454eec.9.2026.12.22.23.59.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:59:48 -0800 (PST)
Subject: [PATCH] scsi: qla2xxx: Free exlogin and exchoffld buffers in
 qla2x00_mem_free()
From: Alex Guo <alexguo1023@gmail.com>
To: Nilesh Javali <njavali@marvell.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:59:39 +0000
Message-ID: <179801277967.3145053.8155719947455161012@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

ha->exlogin_buf and ha->exchoffld_buf are DMA-coherent buffers
allocated lazily during chip setup, in qla2x00_set_exlogins_buffer()
and qla2x00_set_exchoffld_buffer(). qla2x00_remove_one() frees them
explicitly, but qla2x00_mem_free(), the common teardown helper used by
the probe failure path and by qla2x00_disable_board_on_pci_error(), does
not.

If probe fails after qla2x00_setup_chip() succeeded (for example
qla2x00_initialize_adapter() fails later, the DPC thread cannot be
created or scsi_add_host() fails), qla2x00_free_device() and
qla2x00_mem_free() run and the buffers are leaked when ha is freed.
The same happens after a PCI error disabled the board, because
qla2x00_remove_one() then returns early before its own frees.

Call qla2x00_free_exlogin_buffer() and qla2x00_free_exchoffld_buffer()
from qla2x00_mem_free(). Both are no-ops when the buffer is not
allocated, so the existing calls in qla2x00_remove_one() stay valid.

Fixes: b0d6cabd355a ("qla2xxx: Enable Extended Logins support")
Fixes: 2f56a7f1b5d8 ("qla2xxx: Enable Exchange offload support.")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
    - f305a7b6ca21 scsi: mpi3mr: Fix throttle_groups memory leak (missing release in the free path)
    - dc035d4e934e scsi: qla2xxx: Avoid that qla2x00_mem_free() crashes if called twice (mem_free is expected to be idempotent; the helpers used here NULL their pointers)
    
     Build: Compile-tested with x86_64 allmodconfig: drivers/scsi/qla2xxx/qla_os.c.


 drivers/scsi/qla2xxx/qla_os.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/scsi/qla2xxx/qla_os.c b/drivers/scsi/qla2xxx/qla_os.c
index 3c412c7fb6fe..cff79e023b63 100644
--- a/drivers/scsi/qla2xxx/qla_os.c
+++ b/drivers/scsi/qla2xxx/qla_os.c
@@ -5038,6 +5038,8 @@ static void
 qla2x00_mem_free(struct qla_hw_data *ha)
 {
 	qla2x00_free_fw_dump(ha);
+	qla2x00_free_exlogin_buffer(ha);
+	qla2x00_free_exchoffld_buffer(ha);
 
 	if (ha->mctp_dump)
 		dma_free_coherent(&ha->pdev->dev, MCTP_DUMP_SIZE, ha->mctp_dump,
-- 
2.43.0

