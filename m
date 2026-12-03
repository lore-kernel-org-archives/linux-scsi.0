Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306132;
	b=1V3c87WyJkQvatg4e8f167SVGiv1Ku/VZFzFF5CWwsnsylz5vkH7zi5NL+aI9SU7AjiD
	 CX2Afkf95zJcHG52AiMp4ReOvLZ6ou8favtytOZraGeQs49HZhvLVEwsLYOhUxij/WkPE
	 xKgXgJZKukh0RaukWSSP3QB4ExD6oW1xnsCGGstjho+gzS9lZVncAXuHF8hqRBDjqD54L
	 QXeB3YQE4o7U/bYd4iBV0wUMgKc2BktJ73iixvzdOTcvrAfwa83aDD1opF+BpBToOAxiz
	 6vuit4jiJMnCO5CcVNhRdTIsqb+6oTvk8QMojsllD7YByr8xAm6wjkec4GCa8w6UBag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VvV/qDQoxgZoRL3Fx97OK+SUW3xjeHw0gODPA8q77pI=;
	b=vTQDbGNlO/cPdeIHgW7auCO6NE+XZwW7Z/GfYx1Am2NjCBxigVxLcCvKbaBmidjYWk1V
	 jwLdqkwTKrnRn66H6MdvpB6D/tye0Bq9U4CcmJqLlHj2v0IoBzUoj45TC9pznVsvq/Aey
	 5XlTiLphukoF4pkf1E3UyERpQDFWfNKnGz2WbOzXSDXBTP7x1Qx26QJo0h3IAil2voaQe
	 IacmGM6emgGf4LcUHppcE7aApOZsaN7vHrWUqn6htMms8FDv6pPeya1YF4TVbak40HE7G
	 d0l8dFgPlMskctJviXmQ/j+S21+wSTosvM+kXnAZnGrCXn7k0hq616SQrK9ufP73X8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZO/qpD+P";
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C60606A322
	for <linux-scsi@vger.kernel.org>; Thu,  3 Dec 2026 13:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C60606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZO/qpD+P
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so5897735b3a.1
        for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 05:55:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796306131; x=1796910931; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VvV/qDQoxgZoRL3Fx97OK+SUW3xjeHw0gODPA8q77pI=;
        b=ZO/qpD+PLCfI/z2a96g8ybdQ8P72Cr5M/MdFnpacCfmQpFd3yokmlS256RjsyAUehR
         pZWQbljJR/QSjrayK+nYm6u8Y7BE6csVo/AJ1kwT7vX7GfHtVufAWzaynVHOeXwrwPIv
         92lH23MUI40hTmiF41IqPoJiB7tHVbE7bwdDcSZpQXW8SVAvd7AxlfA4/TMwCozgpKNa
         PyHEHoJjhYa16wmD5LbtHi+PtzlIN/m5h+j27cGMetqnKlJMqiGSo7tX9Ix/YyVbqhqC
         0l7OJTYa/5cHo4ULjKeZ9gJYJiYSEZ85KkG9mysjehRGxD9Tlib/b9PLQYWW1/zufVwp
         kxUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306131; x=1796910931;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VvV/qDQoxgZoRL3Fx97OK+SUW3xjeHw0gODPA8q77pI=;
        b=KKEcKfP5v4NqoLbDZ6Lr9hY4gnde1C+42LuGU8nSPqZR5DjJA+f19dke9iOt4ohsLm
         rMKZ4R8hjfDvWgWcrQdUC4t+lRooaJtCVNqL9JD7BRCT3taYdtri2FOyVCH9eFpAUsIS
         PynNalJHZRZc1XcMQfMPdT8e7pgOcqnu68TlNcnYQ9pnMl/w7w4QVJknDUVmvI0UdJ7h
         xPS9bEHdpjHyP/zE81t8wxsJnpcniOB3VJhrYqEWH4FXtxq5/jeTD2mAM0dnyDUDS13s
         SL2TlF57iRymHDL0s/pmSpXIJHe4souB0+Dcb5YlYU4qVzWkqa1GJBhMA8V9daNwf+Rz
         EmzA==
X-Forwarded-Encrypted: i=1; AL+hErE7XzvIlaF/HRJFmn8Q1tTf5oBrLUykxWAOlRbNlRTHSRResPDFfgHuc73dYvqaaLyWLhE4WbGhKzcq@vger.kernel.org
X-Gm-Message-State: APuU4Z/bnDVRD41Uf7diOyEsubjCGe7bY9HKUDNR6ivPBY/pCsLg4x+a
	7poG0B9HQ3G731KbDKAjvl1RVn8JozWA8863EBieJ/RRaKCJfWA0AI9V
X-Gm-Gg: AZFdTZfKXAarE4AHE2MzkwYk8kM9W5MfQv0dg2ELciaROOb5GDZnv37MtskMCfsMhnt
	wBxyUGjSuH9S2NjXtg+y9GntosQ1RkhnXU3Yhre2r91GRlyJN64q+9ugsMQ7TclaASUeKpySQBc
	h8B4md0UqEk3hYHmB71U70L+ZDgFKumRyG3UWUFlGPdIvWiZQBUMxEFwWkjJ409rcassMRc2rX+
	vVjIPy2ChsaPkomxtWrXwBL/OOTPxbUV2wmQmZFg6q0sF8IVJac9mRjk8FULtWE7sO4uCxTIfds
	DIN8KygZ9d7yeVHz5cMlu50D5RmyTCAqzZorOft+Ey4SSAj4vwB1eNohIeDZSaSZiGLykzh4Dhe
	bcT8vJSoWBRL04D3aHmab4anMIBwKDPXAt3qI2kq/yvKEbl4nTrCDo3bngMRvqfcCFhBWuZO1ZQ
	5GLs9ONYUArzduCHJ/rWqWCq2ZrFlzaeQtEf6Ko/hyQQTcakHYDJYn2Kp4wbEG2GASXkvxWcdS2
	n5G4AKRCfEceW0MV6GJ+jwXwGU58RJkrfy9C6fOpEd+OHNv8kJ+W4/+fgD82fjdQhM6pFvrJ+dU
	Zxh6VzxoOg1bIJ//eDw0zTQgr3JV9DcWJtvkvcI3hD3BBcOg3g==
X-Received: by 2002:a05:6a00:4217:b0:89e:ad95:e01 with SMTP id d2e1a72fcca58-8c87d1254f0mr40259760b3a.46.1796306131058;
        Thu, 03 Dec 2026 05:55:31 -0800 (PST)
Received: from localhost.localdomain ([112.170.44.210])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873b27900sm24044794b3a.47.2026.12.03.05.55.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:55:30 -0800 (PST)
From: Junyoung Jang <graypanda.inzag@gmail.com>
To: Bradley Grove <linuxdrivers@attotech.com>
Cc: Junyoung Jang <graypanda.inzag@gmail.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Gwanhyun Lee <gwanhyunlee@gmail.com>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] scsi: esas2r: bound binary sysfs reads
Date: Thu,  3 Dec 2026 22:55:22 +0900
Message-ID: <20261203135526.1026638-1-graypanda.inzag@gmail.com>
X-Mailer: git-send-email 2.43.0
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

esas2r exposes default_nvram as a mode-0444 binary sysfs attribute. A
1-byte read passes a 1-byte kernfs buffer to read_default_nvram(),
which writes the full 256-byte NVRAM structure into it.

Patch 1 builds the defaults on the stack and uses
memory_read_from_buffer() to honor count and off. Patch 2 bounds the
copies in the mode-0600 live_nvram and hw read callbacks to count while
keeping their offset-ignoring behavior so write-then-read exchanges on
a single fd keep working without a seek.

In separate QEMU KASAN runs, a dummy SCSI host registered
bin_attr_default_nvram or bin_attr_live_nvram. A 1-byte read of each
attribute caused a 256-byte slab-out-of-bounds write before the fix
and returned 1 byte without a KASAN report afterward. Physical ATTO
hardware was unavailable, so read_hw() was only build-tested.

Junyoung Jang (2):
  scsi: esas2r: bound default_nvram reads to the requested count
  scsi: esas2r: bound owner-only binary sysfs reads

 drivers/scsi/esas2r/esas2r_main.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

