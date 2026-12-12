Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079838;
	b=h0Br756avGsVkFnsqj6/aEgXeoClXyc0qO7Kd2JhyVe3aa4W16giKA8Cb7db0MJU2riw
	 bekyZsbPfcurRqshikW5o9kS8Ke6jPDgQFEh+jeSzYzSG5UZgwx6QWPMezn1jbWzIljx+
	 qYvszeW7Gm5/mUaCmoODZky5r/EJCFGI3naVwLCilYAfdvOgpSPHSw8nssmzcas7dGFOL
	 t/o9Ph6xCyOYyN9y1hRglH6SaxLRUgl/QHAotcDmwa3BJHi8iwvc7snz+DWoMLUx/TOk6
	 +d0bKNuE1hl/focCqGi2KSNMICKydt0VWKIl6QyvgRkuxk5doN0AkUtrLHJyt0qA9ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=XB5Mt62VyGt+IPe+gyVw7JRPk+vOBkAeEsW5LWDapAE=;
	b=rUB9TgB2otjpUM3lQjjyFddxJ62Du6qoeOaZt+5VMMTlX9VCVRTCjQ5cVwr88Xiax1Av
	 P7WBwOoQ5Y9ZGRklsS1dBADk9PLhyuS+jqJe6vAchWsVaOyUhFPF2M8mkvoKk0XCaAPnr
	 cMrypXo5ZjcKJ2OlNDgFAYAE5RijY0Sd6H2KrnU0zxdP69ICVFW8c9p2lQPh7pIUx3Ddh
	 Pu2vmXPwDucbZUMNJCfLIceKpmZxNLlsn8Y7AObGqrhRpz1YxDkNEFaqXw3TiCz00QSAe
	 h5O3UPElh7Y1/uKQwD7NcMtwPjsNbJocDpK2MSijgN5EDO4UEqGADWymzC9MdOwokEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8lgQ+wH;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C62D606A31A
	for <linux-scsi@vger.kernel.org>; Sat, 12 Dec 2026 12:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C62D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8lgQ+wH
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso870659a91.2
        for <linux-scsi@vger.kernel.org>; Sat, 12 Dec 2026 04:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079838; x=1797684638; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XB5Mt62VyGt+IPe+gyVw7JRPk+vOBkAeEsW5LWDapAE=;
        b=D8lgQ+wHJNBBlboUXFgD/jR7Jsh3AVXotLAbx5B5lQlmPnFDG12pujHwer3WUgQ/En
         +QYwOt1A+qk2RMtN0+v+pQ8X6rkYOlkUtoZNnX8NdSrvhfASMedDtlz98Z4DW8gdBTDZ
         p6TS7f9T6cW+Y/L4oWSrRw6JSJ98NJzrJFh/StiZSCbbvywJet1wFA15qV6ZOQQfu3gw
         lCFNcoQrdCkAATQ7Ea5X7a0Hq9xzIOo7jSYfcZypYd3ljXLcbPqMKtVVjqKPBF/nb+wO
         zbprMMgtu/tZFxUCD6Rt58C0j1WWv9MLnddLBCJl/a56DeUevfZGuPrKLMC9VS919qY9
         4oPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079838; x=1797684638;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XB5Mt62VyGt+IPe+gyVw7JRPk+vOBkAeEsW5LWDapAE=;
        b=sa1DpMzXs13V1B8ZJpuzMRgAVYuZE6s4gILYPCk6RI0D6rWxV0enY/q01F4cG+RT0g
         XKudbuwRLUXYQqCt8eobY9uwqXpF620wv8n01rJ7yllnyJGQ3+DyJqmIEhvoeHs+SIBg
         5teJkEcjmfJ54+1npl4Ta75/Kjlt7bHi24Oo19AW3GyNtxiGpwyaqbbjHTB5ursjW5ha
         pnesPOE5+DLdN/H5fPcaloKfTSW6DclxxEuNEUZrf1xldiiQ45tUqawRez8ee4Kz2un2
         HEE91g4DgNLMT0P5QsUOQGr00JrFi6aVCf1hvaZVeXeeEMgntSuGN+KLPaE8Xqve3KOe
         Q89A==
X-Forwarded-Encrypted: i=1; AL+hErHNTUUrhytAfZw7e8isqhXHtzMIblFhXcaV60ShMElh6M6m/W1Vxfzzth5DZPp83MX8D7SIc8eB07yN@vger.kernel.org
X-Gm-Message-State: AB4q+uHQZvv62FXPpyKeUUWODb8tyTijNYgyN8x+XpfisLEOCL8BS1Cy
	K0uL+FL4P/2wQN5QrDG5wfmTkd5UfANERfFMc7a7dcWR7P6p5iElZYVa
X-Gm-Gg: AZFdTZc5aDqauH0MK+JYGRbmEN5NymuwTurFQf8nl7jMF62bNFwJBOX0GlmXvODW0vB
	I+piXqDBT5Cpe+i752dkDasRUBgiXnNIW1onxB8W54dd7Nx4Xcc7LiuxzmgAxevHaQJA6z4kHgu
	SWibT5txqFcvWVlkg9teRKeS9LkT3EnK2RBpV/8+Qk/AhaT712jpGlpvYZjRW2gWcCauaRoH8Nx
	2+7ehnhjBIjyH7hYuqRaLXOb4IP0wZACX9t0yNwT1vIbxhudH9oF+JBtsYVIrbuAEWW8B3eeYEt
	qQdcuvhovqq4dR810l81jIRqYrTY3q/Di0LzK0QaOsyVFFpvqEc6mpI0HYo833eyAXN+C/oao33
	h7/j4DU0QkuMR3Tbgds3TK6hsXYNAkfxKONsQ87enjwV8t3ysw9bQip+u5wctX8KHSLIAZBvLE4
	uRtW/UhU+pobvA2W17/ry6MhHkoFPJNEFcAxK6x+6raS6qLWgWyuxf5Mzr7VuRNTKT49vmosNeV
	0fUQiSvqrQCSOH3Zww3trVV1eNzCtwKGFb+Ppifq/e82FBjDyIUkQ/M0P7pr81VNRAkwkYWg9Ce
	4/CcuxdqCClYrcDtn31aCjeBVio/p7R4Se+Bk9W/
X-Received: by 2002:a17:90b:2d88:b0:3a7:9e3d:b3 with SMTP id 98e67ed59e1d1-3b8ea02dee6mr491159a91.66.1797079837899;
        Sat, 12 Dec 2026 04:50:37 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf508c5dsm8413580a91.15.2026.12.12.04.50.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:50:37 -0800 (PST)
Subject: [PATCH] scsi: mpi3mr: Free driver_pg2 in mpi3mr_free_mem()
From: Alex Guo <alexguo1023@gmail.com>
To: Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
 Kashyap Desai <kashyap.desai@broadcom.com>,
 Sumit Saxena <sumit.saxena@broadcom.com>,
 Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: mpi3mr-linuxdrv.pdl@broadcom.com, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 12:50:32 +0000
Message-ID: <179707983250.2599090.7641438081229323020@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

mpi3mr_refresh_trigger() reads driver page 2 into a kzalloc()ed buffer
and stores it in mrioc->driver_pg2, freeing the previous buffer if there
was one. Nothing frees the last buffer on teardown: mpi3mr_free_mem()
releases the diag buffers, throttle_groups and logdata_buf, but not
driver_pg2.

The page is therefore leaked on every controller removal, and on a
failed init that happens after the triggers were refreshed.

Free driver_pg2 in mpi3mr_free_mem() and clear the pointer, next to the
other per-controller buffers, as done in commit f305a7b6ca21 ("scsi:
mpi3mr: Fix throttle_groups memory leak").

Fixes: d8d08d1638ce ("scsi: mpi3mr: Trigger support")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Evidence that the bug can trigger:
    mpi3mr_refresh_trigger() (mpi3mr_app.c:734-748) kzalloc()s drvr_page2 and stores it in
    mrioc->driver_pg2; it is called at init and on trigger changes. The only kfree of
    driver_pg2 is the replace-on-refresh at mpi3mr_app.c:747. mpi3mr_free_mem()
    (mpi3mr_fw.c:5018, called only from mpi3mr_os.c:5775 remove and 5854 probe failure) does
    not free it. Every unbind/unload leaks the page.
    
Similar fixes:
    - f305a7b6ca21 scsi: mpi3mr: Fix throttle_groups memory leak (same function, same missing kfree)
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/mpi3mr/mpi3mr_fw.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/scsi/mpi3mr/mpi3mr_fw.c b/drivers/scsi/mpi3mr/mpi3mr_fw.c
index f0d3cd398dd0..99b1e9cf7a40 100644
--- a/drivers/scsi/mpi3mr/mpi3mr_fw.c
+++ b/drivers/scsi/mpi3mr/mpi3mr_fw.c
@@ -5186,6 +5186,9 @@ void mpi3mr_free_mem(struct mpi3mr_ioc *mrioc)
 	kfree(mrioc->throttle_groups);
 	mrioc->throttle_groups = NULL;
 
+	kfree(mrioc->driver_pg2);
+	mrioc->driver_pg2 = NULL;
+
 	kfree(mrioc->logdata_buf);
 	mrioc->logdata_buf = NULL;
 
-- 
2.43.0

