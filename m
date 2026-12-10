Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897441;
	b=Y28j6v2mB+IUrZytDya+ZDb29y0w+FZn1yCQnGN0nh565VBxxlFrTBe1uzFRGCpzJM/a
	 +rgvrP85y/yo3R3uOyEUPz/BM1e9VsgFg7TWW4A9kvkcwe8AIRrKglgJN0Aplt0C0+z3y
	 SyFBzrV1LnxQAA9csqefisqcUGJ4Bey3TzAdz4iocy9kOBaXSYLpNzfUd9aBT0AZHN4HG
	 grItRyDqUQA1nLjYv/ICafPRnOgsUa66oArgfUGi9/sdpjhe3xd1tpbJhbxm5V70P7ilC
	 lR7RHaTs/g0vGX1pKktvYrRLHbypUxnSHMF3rWcyQvFm0FTdAhIAFSEeREOuV5h7gfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=46cpDPlHtiuj4vRpGwP8w/JRWwTCqbwmlrEpDhrAS1Q=;
	b=ykyyGUDvkhblDmMPaSql4bV6BCsjRKkFRvLTxhnb8Ravwxoh/SE+ssp6dVfWietZrNpa
	 9xPtNsVToUdEihoy9fHQ3w0mMGysAGEdnNli9TVf5cNWd5viAK/LQIIeXf/zJyRrOWfwI
	 WXg0TsL50M82DjKyfj1km8jXkWM2zdb18Wxc6bi97SHymAGo2oA0QzPtIuTIXp9q/x3tE
	 4x11qJ55SvSfIiM5bL3TJ4mpnTVfypvVWUr0bWCMkoGdNPkZVymDODWh3ggederVZleS6
	 QQm2nmaPONnw/sjW9qmg1R0NIKWD9PuN6Xjg/+IU1t35e+Lb4HSSCvykpIqwGTGiaTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VF9i4hdl;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64126606A68A
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 10:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64126606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VF9i4hdl
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492690dd5daso363521f8f.1
        for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 02:10:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897440; x=1797502240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=46cpDPlHtiuj4vRpGwP8w/JRWwTCqbwmlrEpDhrAS1Q=;
        b=VF9i4hdld20fxgoHeRe15pLWmR/dO0D/9jWfMuN2ol0MBbH4gf7n1G68gAo61h923t
         4sDmLj9fmhoqVxuaI7rZg5AaR+rxo6W2kS80i2XLCaFa274dVLpNxJ31DghgBJxg9FmN
         blmum5N0Vcu8yt3U+j81BwHIaMGDuhOvyxjt6dI5WOeIhepojx+7QiffNfmTyNZi0D52
         SH7JqJEU92Uj4PtQIPC2ZsQKwgHC0WgcOprugoa/ayoQ7jTtJd+5jNRqZvK/mHYBnyuG
         DpyY+JkIMa/lnN1Jw2lCuTVniwy/zc/BC+qJONAjdXeGn3q3r1OQbIbDsCLie0hOp9GD
         LxWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897440; x=1797502240;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=46cpDPlHtiuj4vRpGwP8w/JRWwTCqbwmlrEpDhrAS1Q=;
        b=pd1wkXaaNaS5ODbtxv1HqvLAiVy0sAt7nyNkpgRHWvmtkE4PnS9yTF62Wgub1v1xap
         WT+LyjqkvsHe7PW5Za4yRD7eEGpH24GrfnD7chlB3ylXzq8ghMP0mHdyGN2nDJV3l261
         s0pUi4z4VntEfMH18y2SjNLskLf1xJVZiy6GXGBxboAsXlegxrGRb0TYv48hD28IphGk
         rXJCgu3wVo6rue6Um0F/4AjW/ygh7bkvf8dGqh4SvzJuRvuRwiu1rlZf4WsQbLJfCHIu
         9vntgfRZlxCcPMdyiKrgAhbomnSIs3+GqCHbWzzlRFBAhBg2amzrxDxZ/dop1C/BFrOX
         tBmw==
X-Forwarded-Encrypted: i=1; AL+hErFDTRb0Z/624L3qTj0y2yR3hErUHNWRJFYxFMJdRyPHl7ZRWs13TO30lQT3yqcJIMy+CmwDiSPgKPk/@vger.kernel.org
X-Gm-Message-State: APuU4Z/xJZpFEatRrhS4MU5AVtpIjW8uQiHrv4l5v1zCxvtLc2i0MoG8
	JaQ+JXu1AFg1cheMM7798tTKyM2cvTShSfqRyHZAwvnqnrhxLOQhZUQ0zBHqig==
X-Gm-Gg: AZFdTZflql1Lvj7Y/ZCuezbR7aEC0+xcFt6AsO5klNwfCGyoDFD4cU8tkxUt1S5rk8c
	tv+ioUlfhDt/g1uZysrKgf/6rArMuGBs/JGAL8x9/v59GOOCN3ALcOuBNgffmTVbG/sJkP57syu
	yhJuHm/jNN/eC7uXuQniWpJhHW02dsR0OclQ8sK2hCBXHCgSk1xUQ4CHPewNoSOv76jsF5gnoI2
	xgMjAjyYEomuULSBFZroS2LN4iEibLO1BTbStjEuP06Iw0UhnJTmarMqc753/vyq3NbbdySfoov
	hV/gvLbgOqJM4yh+Kh7fKnnysfFg3JYWtttI3yqu0nz2iseU8fFueL5NGtyeY1MEX3grFGNSu32
	iZKMm/WKhVVV13CEH/PBj0+ocJviHq2LN96WdbDu0ETl3pUGEJl9I+5LtVDfJNQbGEYmAAGvF7a
	DlrfbjImDjabQk2ZYQ4LcFY/d4uy8qe61SmBeQskVSd4QpW3D7AlLsa8iFe+SrgITaV8j23SnLT
	0HBulEJtE+r69etshMcxa7Sv4NzbzPPeHrAlixq87WaU/MaywnjxVEc/EHZtR/h0UQvwRyAil/b
	vhp/j0xUOLKAn0sI/UNp9/Sw5VJTi873DA2STNKdJhTep6MO0WTthunMjslnwg==
X-Received: by 2002:a05:600c:4e55:b0:4b8:4af2:88b3 with SMTP id 5b1f17b1804b1-4bc0ed3d200mr100701415e9.22.1796897439771;
        Thu, 10 Dec 2026 02:10:39 -0800 (PST)
Received: from foxbook (bfk173.neoplus.adsl.tpnet.pl. [83.28.48.173])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02585dsm50965725e9.11.2026.12.10.02.10.38
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Thu, 10 Dec 2026 02:10:39 -0800 (PST)
Date: Thu, 10 Dec 2026 11:10:39 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Andrew Hunter <andrew@hunter.camera>
Cc: Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org,
 linux-scsi@vger.kernel.org
Subject: Re: UAS: ATECH 11b0:a019 (ProGrade PG05 CFexpress reader) needs
 IGNORE_UAS
Message-ID: <20261210111039.46b22a56.michal.pecio@gmail.com>
In-Reply-To: <16314B2B-05A0-456B-85E0-AD906C75DB5E@hunter.camera>
References: <16314B2B-05A0-456B-85E0-AD906C75DB5E@hunter.camera>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 9 Dec 2026 15:58:30 -0500, Andrew Hunter wrote:
> Hi Oliver,
> 
> The ProGrade PG05 CFexpress Type B reader (ATECH, 11b0:a019) hangs
> repeatedly in UAS mode during sustained reads. Roughly every 35-40
> seconds a single 512 KiB READ(10) never completes, hits the 30 s SCSI
> timeout, and is recovered by a device reset. Transfers stall for ~30 s
> each time.
> 
> For disclosure, debugging and preparing this report was assisted by Claude Opus 5.5. 
> 
> Kernel: Linux davincibox 7.3.8-1.el9.elrepo.x86_64 #1 SMP PREEMPT_DYNAMIC Sun Dec 6 02:01:35 EST 2026 x86_64 x86_64 x86_64 GNU/Linux
> Host controller:  01:00.0 USB controller [0c03]: Advanced Micro Devices, Inc. [AMD] X399 Series Chipset USB 3.1 xHCI Controller [1022:43ba] (rev 02)]
> Link: SuperSpeed Plus Gen 2x1 (10 Gbps), rear port, no hub
> 
> Tested:
> - Reproduces with a Thunderbolt 4 cable and with a plain USB-C 10 Gbps
> cable
> - Reproduces with dd if=/dev/sdq of=/dev/null bs=4M status=progress
> - Lowering max_sectors_kb to 128 or 64 did not help
> - usb-storage.quirks=11b0:a019:u (IGNORE_UAS) fixes it:
> no aborts or resets, steady 300-500 MB/s.

Hi,

Do you see any new output after running

echo 'func handle_tx_event +p' >/proc/dynamic_debug/control
echo 'func handle_transferless_tx_event +p' >/proc/dynamic_debug/control

and triggering the issue again?

Also, I recall seeing a patch adding a quirk that limits the number
of concurrent operations submitted to the device, which helped with
some devices. But it seems not to be in mainline yet.

Regards,
Michal
