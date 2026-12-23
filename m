Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028162;
	b=UJvGeuWmI7KsbhC4sl0GgN9/LuTWsyBl3nOglQ3yKSRdCvoe6bdoJLW8tqs29cPlUp11
	 YHtfyiCo7ckA1YWoUE70nwwK46ITArLOeAuNWHKU7ohllyw9jIH56Hzoh2W/Gk+WWG759
	 /DdHWRljlOg5YKX0lkTfHKCJ22DocCnmHqLDFge80ybghZCxhVCwBVLETy2NkRKTUkcgY
	 6GAcBmnubRt7Z0DBXbJIiXjeygExe/8geyBDQoVxHEVvY0Fb+FCXKu0IeiLfsaUI8i8GL
	 VbbNuMowGPZw2EyEyLaVXM0FH+dgK5gQRkgeF8zoEQYHzMyrnbry4QSkynAmUNq8eaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=foF/9h5ck0qs4vRNvqDS02OU413UqfdaBxBkPV9vhfo=;
	b=cG/5PH5RsyZnFfbQUiaQDicVIAjqaRsJdMrAK6tsWv9uBKrAoy4cOEBnMtvFWFuhAl5B
	 UyXOY9JWtoWfK4ox6K0C6lj8tk2IhBLX3UpSunjXMqAVb+phm8FZfkK9dJ48+CC4/tZIT
	 syNV/NLYMQ7WbtbmqZYnFjnj5f3Xn3TjplhO9dBXH41EzIDvgxLzorgIAJeXuTfTGZD9+
	 r6U9pp2qbgdqSPEWFOzprjn0hlsHHgt4qZCpWyVc6wMG3alrky+GZTpUwnmGzwgxS91sg
	 xTwIPW3q1xZGaTaGxnSVyoyKn9XuLtb+FIcbkYzR3pLsM6lhtpA/xUjCMeNlQQPFycg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BMImkcaB;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A37B606A31F
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 12:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A37B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BMImkcaB
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f23e273f34so877620b3a.1
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 04:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798028162; x=1798632962; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=foF/9h5ck0qs4vRNvqDS02OU413UqfdaBxBkPV9vhfo=;
        b=BMImkcaB+TrJ5ifRRBgKjLNgyf0dYEHUwWT5bBpD2O/deKnKoQro/0g1VY/KQL/hHD
         64q0F1FJXAvrcGhV6M1IEKtpqQfswiUuh4xHK8QvuFpNJ66+GmMimzFMl3Otlopuoyei
         Nq0a9Ecx9grNrIKgT40aToW8nwjYroxJ7queHfmffdHTRi9OfsEUHZbs//s7QU8PFA+u
         cvNCaB9UL6kDN0RRWwNh5z68/p5YuBM/kn13rwMGpyARKGV/ElwGBH/fTJ2iLP1qEk0k
         50WubyCe3qWXW3NGtX6aE2cBXAW8hy/kYm8s0hEuqmiSQKObkwCezZl9tDUBJLZ6tETK
         yFlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028162; x=1798632962;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=foF/9h5ck0qs4vRNvqDS02OU413UqfdaBxBkPV9vhfo=;
        b=xJNUC+2CgrnYYEo/xUVwz8iLelXTkU4lRNvnh6PdolVflomd3bgmAvWstwZ9KpkbdK
         jm0xK817SeTdN+xZInyGbtiOtzlOQrDcxQmaZr7bOLFcXSbMjJkH1RIC0xWGcb/eaRA8
         PTJmK97Rwe9Jr+YqN02LV+Ha0fd7emMSJ/ynHr19Dcc2PUDNCA4Wf7hoA5lHgdi9UN0R
         wQDuHXzqh9idj21hB81q1sQ1jFLGPNA5nfTYPfVfV9mygd+50pRC7UT9irqLeS2JkR5F
         LbtSrrElvgUZXiALXVDOrk+87jMOFruslhs2tCiEDOdds7wW2U1HsQfWs9U4hw6duGqs
         96SQ==
X-Forwarded-Encrypted: i=1; AL+hErGFv7T8PhVVbTzWSu44fB1Lvpcpaf8/hbrs8xsXlG/VK+B3P8JpuuQKIYATtWLg7mcvq5oO5GX/paPC@vger.kernel.org
X-Gm-Message-State: AB4q+uGBo6GvND8JEHpjtvkH5iU5GlGD9VgLci0fgYLVnTAjz2eWzclV
	uDY0o/zZfVM9tcAhqJfLpFOeSGl80E6OGighP/ShSXo7xrerjeiZO3Qz
X-Gm-Gg: AZFdTZfHD+31UCNBYJSPq0YqALtdQv+QsYFTcrM/9PNM7lp5VhZWZ5JLHWYaBLnyTs/
	UN/aV4VhX9tZ7Lx1tc86EeH9y6Eyy8SYHiJHxoygccHYJsBO3lOzQUAb9BJmbObqv4ArKma4koI
	L+1a/k9clqaCmxdqImbPj+vt/4+R74PuWeNlfjdn+5SGSvVtK1HHYFGYuFD00vfHyGmR70ufR7+
	ZUYwOOcN+vz5lpbeBmE0axR0wH/W3hczUfuVuXFSErPOkt9NMHA8m2uEsmCXYUNrRKa1K7Vm3V7
	o2pFVrQsYtWAkfPN35ZLNj/MmDjCNvGk3cthSoEjhSswfFGJojnviLDXcqydkGR+8r2eXj4hKbp
	mmJv5jwp7UoB3Ha0HveIyo6FI62CMkiVck3fJDW0BlccgT59AHKqaIAgN51k6qOMalryIRhtzvu
	UemQMxqGE90Pb0NDC3CoAvDAXlZ/RnffIr+QwG7A71qIM2VJEipPFeE0Uq3t8nycjouJrTwy71c
	A06wXrFfwSnq+kd54vWId3ynZELyyvqQCDQyuUtDWS/KcncguxH2A+82V8NRzvgfrJBRmmGaMFO
	XDxos8UK+hVZd/h1mif4JXmIdGCcsf/AFzocCTrWLPpoCMsgUfOTs/1AsNavoA==
X-Received: by 2002:a17:90b:3b91:b0:3bb:f479:e25f with SMTP id 98e67ed59e1d1-3bbf479e3d6mr992052a91.8.1798028161708;
        Wed, 23 Dec 2026 04:16:01 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm20276320a91.10.2026.12.23.04.15.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:16:01 -0800 (PST)
Subject: [PATCH v2] scsi: smartpqi: Free OFA host memory when the controller
 is removed
From: Alex Guo <alexguo1023@gmail.com>
To: Don Brace <don.brace@microchip.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: storagedev@microchip.com, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 12:15:57 +0000
Message-ID: <179802815707.3367695.6445661894987334915@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

When the firmware requests memory for an Online Firmware Activation
(OFA), pqi_ofa_memory_alloc_worker() allocates it with
pqi_host_setup_buffer() into ctrl_info->ofa_memory: a coherent DMA
descriptor block, a chunk pointer array and the coherent chunks
themselves. The buffer is released only when the OFA completes, aborts
or is cancelled.

Neither pqi_remove_ctrl() nor pqi_free_ctrl_resources() frees it. If the
controller is removed, or the module unloaded, after the allocation and
before the OFA finishes, ctrl_info is freed while the buffers are still
allocated, and they are leaked.

Free ofa_memory in pqi_free_ctrl_resources(). At that point
pqi_revert_to_sis_mode() has already reset the controller, so the
firmware no longer uses the memory. pqi_host_free_buffer() does nothing
when no OFA buffer is allocated.

Fixes: 4fd22c13ad44 ("scsi: smartpqi: add ofa support")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Free the buffer in pqi_free_ctrl_resources(), after the controller has
      been reset, instead of in pqi_remove_ctrl() while the firmware could
      still access it (Sashiko review).
    - v1: https://lore.kernel.org/r/179801378753.3163454.197872259873600351@gmail.com
    
    Not fixed here: the Sashiko review also noted that the event and OFA work
    items are not cancelled on removal. This is an existing problem, as
    ctrl_info itself is freed under them. Waiting for them in
    pqi_remove_ctrl() is not a simple addition: requests are blocked there,
    and pqi_event_worker() and pqi_ofa_quiesce_worker() can wait for blocked
    or outstanding requests, so it could hang the removal. I left that out
    because I cannot test it.
    
    Similar fixes:
    - 058311b72f54 scsi: smartpqi: Add fw log to kdump (frees the same kind of host buffer, ctrl_log_memory, on removal)
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/smartpqi/smartpqi_init.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/smartpqi/smartpqi_init.c b/drivers/scsi/smartpqi/smartpqi_init.c
index 9401d9347404..4ebeca62ef43 100644
--- a/drivers/scsi/smartpqi/smartpqi_init.c
+++ b/drivers/scsi/smartpqi/smartpqi_init.c
@@ -9098,6 +9098,7 @@ static void pqi_free_interrupts(struct pqi_ctrl_info *ctrl_info)
 static void pqi_free_ctrl_resources(struct pqi_ctrl_info *ctrl_info)
 {
 	pqi_free_interrupts(ctrl_info);
+	pqi_host_free_buffer(ctrl_info, &ctrl_info->ofa_memory);
 	if (ctrl_info->queue_memory_base)
 		dma_free_coherent(&ctrl_info->pci_dev->dev,
 			ctrl_info->queue_memory_length,
-- 
2.43.0

