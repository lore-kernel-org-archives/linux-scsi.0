Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013793;
	b=XeU1TyCRkdvKd6lbkwk0lPAbGE/rYc3MZiPiXlUEpH5FkOmxlTZ0G3m4+wPIQNcng2DO
	 O9ZJ52mDzmDF7t99xznv/+BlI/aeSoorfqF+iFaIUyehrfkAs+yruJP4y6m9d1KTqEhQ6
	 6G6kmP/2fiRcG0AfBEJrwFJDFCcAf71BJ8NyOFgS9R0T+qWoMqmd8v2nR40fVAaz5PEOD
	 E+5WmwO2JPUmFhtul/NMTRcdm6K/xEN0ESf+qSopUr6+Hxk06oSEo8I4p/ksM9sd235u5
	 6brZY1VxR6THH8Z97T/a98ONiLYEIv5qSqoE/KjkkaSOFnhGg3MgA9xWPTybHRMNh3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=n7RpT5kWnePXomPaQc/T1N9iLMeu3Hc6q47y2HjqkBQ=;
	b=dBQlbY5PiKSGC+LlTiQf0frda11Fboq9NAxytsLixlPVlIFP1/prpzAaLHTEJZE9ygTh
	 NigKimDFIAKncFO/LaMBZeeDoj/xXPWavKOa+eqdgPQHqMGJDs/H4vmnsZ4AY6yl1CbBY
	 nTHTTxFHjV5YLvmGVH0E7s0N9vydAcCEHdRj+/1qYWDkL+bnA/tNQ+a/EDbZ62hSTFYtu
	 UVCMVB3Sg0aOUgNr8NiXz2XW7u1sDX8FZXPBLVzJ2uxOjXyp+4TH61GfB+QCxrA6ILUuF
	 q4sheQJ+Zc9DHDwbCMzLy42lQp+tpzcEUwjYtvRFlEmSDzp+8eQiYJtsmXnnS4JlCbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VI2e0Ey1;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291D1606A33A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 08:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 291D1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VI2e0Ey1
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38d03109f4cso1758169eec.0
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 00:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013792; x=1798618592; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n7RpT5kWnePXomPaQc/T1N9iLMeu3Hc6q47y2HjqkBQ=;
        b=VI2e0Ey16ttjgyTYvgzzldam/B1KkAfKh4dhQ9cJpImmp5HTs0OMI38MrX73bqqqHr
         rG3mEcZYw7iDick9MQwZeZMeZu2TSB/ue3vSvcaJsxBHBQzRi/gAITIyj+BXg5zlfqIR
         GVWpgaZcXxPz8sWZfD6FXoUsStr6Y0kVuWl93X/9DZJXMSq1j7BXggwUfMHvqrowrDwJ
         09qLtyOzr0az2AW99cjKB/kIndoQ6GtwruH5fKsfjHJO+ldZpbRL/Bi+YMnNTJ3r51iB
         d+PsyqX+aCFuPouE2s6oquIOuWc6oDeGJObJ51dypWR9f8wKN0bNdHcQ8z8UlzLTXhKa
         xMFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013792; x=1798618592;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n7RpT5kWnePXomPaQc/T1N9iLMeu3Hc6q47y2HjqkBQ=;
        b=Su4DSnklMY7j4/ttEnTvL1m7UjEfz+73tg5+jJsnW8p7QGwbx6omGxVfP3ANC9/xMJ
         zztkaNqVI6RaNhpZSa+MT6GR46EjXJ7GuKoKapPjRaTQePZLCVgMpV6eaQEU0NO4/mPn
         vWQCk8FWhftQJmrhILW6LHxhNQ044ry6AEamdZAhQfBMAfFT08JekWgoinBX1xfNHach
         doND3t0z+X04X9MgUliMLB6LZlwtT7QUnMyBPqGgCgIuf5JFS0jvb1Lh6bLuNdeOt6Cl
         dmtQf5wluJkK9dBajfpqbrIWa9XrNU/9oxzW7Tw9K7LfpR/veDMVBTijNXnPXrIYCXLW
         99hQ==
X-Forwarded-Encrypted: i=1; AL+hErGiUWF1twHOZhiRZqzbGTnm56IsAoRmOqxzG/50QO/udVroJPkjyYxFTUxvU7DLo2T0eLiH1yFaJaP0@vger.kernel.org
X-Gm-Message-State: AB4q+uENEX/3veGfKRJHR0kNkXfYXKhzIMtXzwxmx93Ojoee7J1U+MFW
	c4twn5FN723BVTaPHMtYVOlt1sYpT6MHJnZguOb1m00K6spJESnfxURdpMHAury3
X-Gm-Gg: AZFdTZdEWEG6fwB3VPlwLE3ugcW4T5t4ZI1U9Cz/1NDOpWXF0wKETdYjNrY6wAsNtb5
	dQbkP1C7HhD89sSyMvyC5iYBVrf4PerRHUvDgaieag1mFcGqWo2D5Gwoyrj/PkmDK767kV1cxx3
	drhl5eIWb6wDh+htCvtTrfhVDYDxU/3x0heVinSeaTQrYuGFCYyjWuUPYND8Luk0j137/JzxOX6
	/0hGtCbgRbK7JLsN3WYESpE42juLZSQ9Gy2XiXUZZvJL3Kd2zhlgL1oGswKFl5yG+4r3gCs7hR/
	zeqsV5wMAhrGSGdmR4FZw0BKWCaF6JrbrFYD96ITMBuCylxWv0h1XvZfG4+0yL9O3qs1oipSbG7
	imZWaiIP+tplUnQ7HbmGmZ5k63aqDVYgED8LB50bKYPVm6pXOLeSBUjTE+M6p0Av88Cmuk9YSKF
	XklE4mQ4XIMXKSp0i8CULWgFgD99tbvsXQfPl9cOR1fjGTLsOq6+EHZx9dqTm2LGeLfvMcZlOv9
	lF7wNSEu33IoSIu5FT/KNNlu4ezQBGXnfjeSAXcGh33aDFt00Rzai4RG74bpAIT85hTBmPrcVNH
	vg9KUBKoGOqgAiY21f3J2YNnDQSfxLyV1xR7KPmnf0/4lGf3T/IWoZ8a4jqK4w==
X-Received: by 2002:a05:7300:6da4:b0:38a:68b2:729 with SMTP id 5a478bee46e88-38b277cf83bmr6279345eec.25.1798013792130;
        Wed, 23 Dec 2026 00:16:32 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm39488759eec.21.2026.12.23.00.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:16:31 -0800 (PST)
Subject: [PATCH] scsi: smartpqi: Free OFA host memory in pqi_remove_ctrl()
From: Alex Guo <alexguo1023@gmail.com>
To: Don Brace <don.brace@microchip.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: storagedev@microchip.com, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 08:16:27 +0000
Message-ID: <179801378753.3163454.197872259873600351@gmail.com>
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
themselves. The buffer is released only when the OFA completes,
aborts or is cancelled (pqi_process_soft_reset() and the
PQI_EVENT_OFA_CANCELED event).

pqi_remove_ctrl() frees ctrl_log_memory but never ofa_memory, and
pqi_free_ctrl_resources() does not either. If the controller is removed,
or the module unloaded, after the memory allocation event and before the
OFA finishes, ctrl_info is freed while the coherent buffers are still
allocated, and they are leaked.

Free ofa_memory in pqi_remove_ctrl(), next to ctrl_log_memory.
pqi_host_free_buffer() does nothing when no OFA buffer is allocated.

Fixes: 4fd22c13ad44 ("scsi: smartpqi: add ofa support")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Similar fixes:
    - 058311b72f54 scsi: smartpqi: Add fw log to kdump (added the same kind of host-buffer free, pqi_host_free_buffer(&ctrl_log_memory), to pqi_remove_ctrl())
    - f305a7b6ca21 scsi: mpi3mr: Fix throttle_groups memory leak (missing release in the free path)
    
    Not done: no reproducer; not run on hardware.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/scsi/smartpqi/smartpqi_init.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/smartpqi/smartpqi_init.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/smartpqi/smartpqi_init.c b/drivers/scsi/smartpqi/smartpqi_init.c
index 9401d9347404..2a39b286c3c7 100644
--- a/drivers/scsi/smartpqi/smartpqi_init.c
+++ b/drivers/scsi/smartpqi/smartpqi_init.c
@@ -9131,6 +9131,7 @@ static void pqi_remove_ctrl(struct pqi_ctrl_info *ctrl_info)
 		ctrl_info->pqi_mode_enabled = false;
 	}
 	pqi_host_free_buffer(ctrl_info, &ctrl_info->ctrl_log_memory);
+	pqi_host_free_buffer(ctrl_info, &ctrl_info->ofa_memory);
 	pqi_unregister_scsi(ctrl_info);
 	if (ctrl_info->pqi_mode_enabled)
 		pqi_revert_to_sis_mode(ctrl_info);
-- 
2.43.0

