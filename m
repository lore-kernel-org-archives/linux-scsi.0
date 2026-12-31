Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706505;
	b=t1pfozy5wLd3NTpUesbcw12XVxEUgHm7m7Cl6AEwzGIihe5v6nrvG7jrNz55h9QQQNhk
	 CwZhx2yUTvMudRbMDOf5G8Uel+RL5xfOhfqgFtgHvjy8LDdANcjW3zLGZipTgbN+32F2c
	 LmcNQQKdFx8mAgd0CooiNmXHGlUhzQ3ywloh0fUkLvSAgDbx3ZRt5cyNmbjPju8U0hHUk
	 Miq09P2e2LofxQrqbD6Qocp78rhbCR+1GtIieeOzz3/nuoakAKtZmcaSyWoLWbPe9bNQ2
	 nAwSqHZ0ESHw4dZrKEWrY9vSDkt4+4p51k0Nl8x8+oO944XyChiAAfBbiZVJyZG5gxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yimGIgbw9tBJEeusKDXEI/AVe89AKWVSLscEGAna7zo=;
	b=a5pasV+G3iRugCqqeTUzp/NXjwYcE4Y5+dLPhHeutIv+TVEcVDZ6ExEXA4uGn6eSUPSR
	 ixWg99Pi2Z/LD/BMD2Q2GYynQirb3DxcQowNa55PbgAtoUfrDHhLdbQSKwRNcZZAfeYBC
	 cTbk4j6n8fRuGBKVhpkS86prYo4iSB0i2f56ud8doZUU3RIHqjMYqCXj5MJmxt6vqvQP1
	 /mFc13Ds4gGtfQDAXRlxGAfkF8KGZueIm9P82oTjP140ojfVBw+1OzNZQM/UHNyb65Cjn
	 9KWQb4h0y7sADmccmrx0jYwlPvQWhQDLXHNoneZ09fhF6pGyhoYHo88CbAbz2PB5cpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGt+EBEX;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67431606A683
	for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 08:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67431606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGt+EBEX
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38ab8092b33so11935494eec.1
        for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 00:41:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706504; x=1799311304; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yimGIgbw9tBJEeusKDXEI/AVe89AKWVSLscEGAna7zo=;
        b=YGt+EBEXcpeAEKk7CGyqPizCH6MDxCb5ZAdrFQclnw16BwqjCY5qFsKlReJiRcnPtV
         9y9AlKx5m4eHGl+xspv1mhT9zoO0KcKiNhlx0pl2aQfuoHovPIFuCX0C7BKjj2IBvSph
         TE5Y+sTlRHJgwadza6dVwZgh2V55gO8yLdQM15V7CL+xyv/hPkRgCY7zHK4Xn2lH7YwQ
         whNUOcR3TdhUkcsL/2NlMfkUL8BAyuyDks/zppwDEVsfK/EIukvTqRMWiT8db02f3qwF
         MiM/tXmjSOAfYZgJwKdYT1npFicMhmQvUU7lUEPt/nC4t6DfTrnCyYr8RwcUOfBpTK8O
         8lNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706504; x=1799311304;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yimGIgbw9tBJEeusKDXEI/AVe89AKWVSLscEGAna7zo=;
        b=Cb6yE98l6vwquupiaXiggW8eZY1KNIbrEHAramR9fB2F0AUbLw8J/VLA0GqB90g+yv
         cOt7CejlP4grQAvlkmWpfnZWUnl7LDGM+DYcSb+FC0D8v2/QuWSASFhdNMG7k8jVwO6I
         ar4AOu+soPyR9ATzHh95Apye4P6kMPSykoZxZ6tQ2ZLYzGTshQ1zybvH5mwXjo92CTIa
         t/RDKKu7xkcVxurW6POtGnTRoKCMvpW5SaqRCVmUZj+iMiRoGPNFPPgrH5t7GPijoVdT
         FAayokDf6EdpxbwWc46nSSLf7EMVUOVUHTToKZpyY6RIxvgZ/Pe9J5UpeTaM7dWOLd3E
         k9Mw==
X-Gm-Message-State: AB4q+uFzzaNSGMMZQTRgToMc8c7qtAHd9O2awb0W7BWIleNO28t0qe41
	9WtoPNGm/vZkI12a8cQpQNdPuyhN7IukLsm56eyPVEks0yTCnAzwjyYa
X-Gm-Gg: AZFdTZemv4tAphvWY+YLIF3NBUAAYvOFS5gxubGvzaPgeRColknK8S/lubINyNgQ0bJ
	ea3SlOoxO/mj1X25AVsZVCrJ+sVKTpRI1ZRMr42HLdKqdk8stGPvUNGyJkHhrfM2epqXNtKAJS2
	rdr523Ruy8/7xqi7LymQ4sJhv9tSEYsSvhfIvKTs9mv0BT8xdwRa1NH4TQBen+tfyYcLw2vXYVX
	ja0hJP/er6Ro53wj1OxsyrhSBq1mrTHJoOvkN8cswkD2vCPX92qTaHNokF5T8VDYGqk9704Lst2
	d08Uuv+H+forQVKiODNJQ/YbjO6SBxLg1PbbmAYf/Q4MOBHx7KkQipY+2VZqKZ81aTCa8ougrIC
	Aah4z/baQ0rbMuFu1Cu5hBErwYi7RPKz9iyIpeoc4cfVwMxV4lUb4noOV+yljn1AJFwgRmAQcle
	VTChPDZKrfIFFG31SFHp2WlyrbHZ+vEyaUmypsGPafTFhSgvCIsztdFwymx0lF8BObBuYaqRCpX
	PsdmfuC8b0YbxQxD7DjCJ1HOUaLiTCYu5e6LJ0aG87V3EJ/0Byw5xar8AlNsmFzCSHT3VCmG/K6
	lQJs9IW7W9kLm74kkoL8OUBnrlbb6wL7Ms9O4yUSKm8HjQ==
X-Received: by 2002:a05:7300:1158:10b0:38d:2282:5d9b with SMTP id 5a478bee46e88-38d22825e5bmr21757112eec.20.1798706504352;
        Thu, 31 Dec 2026 00:41:44 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm76270874eec.29.2026.12.31.00.41.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:41:44 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] scsi: mvumi: Fix hard-IRQ OOM loop and event work teardown UAF
Date: Thu, 31 Dec 2026 15:41:36 +0700
Message-Id: <20261231084138.633091-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Two fixes for event handling in the Marvell UMI (mvumi) SCSI driver:

- Patch 1 clears DRBL_EVENT_NOTIFY unconditionally before allocating
  mu_ev in mvumi_launch_events(), preventing an infinite loop in
  hard-IRQ context if GFP_ATOMIC allocation fails.
- Patch 2 moves mvumi_scan_events() onto a per-HBA workqueue and drains
  it in mvumi_detach_one() and probe error paths before freeing firmware
  resources and the Scsi_Host.

Both patches were found by code inspection and compile-tested with W=1
against scsi/for-next.

Cong Nguyen (2):
  scsi: mvumi: Clear DRBL_EVENT_NOTIFY before allocation to avoid IRQ
    loop
  scsi: mvumi: Drain event works before freeing HBA on detach

 drivers/scsi/mvumi.c | 16 +++++++++++++---
 drivers/scsi/mvumi.h |  1 +
 2 files changed, 14 insertions(+), 3 deletions(-)

-- 
2.25.1

