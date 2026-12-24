Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075872;
	b=mzCE1QJAsyybX4t+RXeBTyWUGw7o1uSa49lrLMnxjvxCekxFbx4rIvDna4C02Ait0htx
	 1MLfWL6HTmBRISKVvL8jQQQvGmPUQ1LNhdhpW3l/XOh5nQSWqCIOkshL1/5BVNaf2J31b
	 qx5NzEpJxIWn60m7LTjXIma/sxK9gli5DiwSZClS5uqyXQZCZru7p0h601IyLgwh+BhET
	 pb2yIJhuv2OFDoTQ8lUwICOpk23qqwNl+d/4PwHKacWqnqF5qUdndI3nzdbImaD9oPUzx
	 TdR9h/19NZFv8k5Chj/YkiYcNC0PrycD0i/EtS9e3/GijAbeEtD+q3Nx765FltuStvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=6J58X3I/9/NKMNcMa1I8/yJbwDN4fVGCvCB6P+OFqmw=;
	b=GvWKZMs5IoiioS7LtNRZZAQamtANzj1ccOVRgvKlLRdzvi7AWDVRzIoqZoo8cE4I+nrO
	 aUx/BhI8yUeBsYYn26QnyzcPSYZ5uDSf3zWSHdC1uGKs5QZs5tNUuoobCT08GZgiZnMzR
	 rB5u6COo3tBUa1GV7rA242SEzaOwWYsvaFK1SJPea+FkcBPo+y8hLyNFNEog5V9wnfCci
	 faAg2rS+t8HBSEcBGum5T6BnbqMtcsXEFssAXRNBnM9ZCceetocRdtrHJsuqyfGTLhLtY
	 lh3PEY0FmR3HCW+btKj7ITN7SHL0tJWzUv1G/9nXCSSuzzvYa9A8vFISV9iMhuaR57Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q7+G5CQB;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D71606A333
	for <linux-scsi@vger.kernel.org>; Thu, 24 Dec 2026 01:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35D71606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q7+G5CQB
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso22957585e9.3
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 17:31:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075870; x=1798680670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6J58X3I/9/NKMNcMa1I8/yJbwDN4fVGCvCB6P+OFqmw=;
        b=Q7+G5CQB+siar6S6ZaacFHYhmAIguHwpFY51HzPAfija53QVh98eG9Q607rU5XgTBp
         lqKy3163Kr4TJ/6QGkTU5xvF3tB6vhXu/a+Qza05kjD4bRXEXaXihsxblxliS6cmgvkQ
         SoNLtUoGQLdLG7+teGt1Y9lTFD9vHkD9wOOqTMI3aClsus5cE+6qx2ZwYCFsw7e+9xLS
         Z4P+TiwS3Vz5p/75vgZb+lpIcVt8H/geYZDEu3hTQMZzu/9YccgYWB5SgMnD4tBRXAQn
         Zoe3r/8RUnmWAtBv0q7lbn9kEFCGEJOH4ADAXsRyU03Y3XdXW60QOcWbaL9o9c6BS2aH
         uWIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075870; x=1798680670;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6J58X3I/9/NKMNcMa1I8/yJbwDN4fVGCvCB6P+OFqmw=;
        b=QlAzfW+ix7vndHgiz53VlCs/lvw2qosYJxBjALeT3Mt5nspboGcHh4T5xm2SWBkoXx
         M37ndGM7YFzwWZapkc/m2LlvfMFgCJpjqex0zPWMib1dF/xkrr6QIC2EPXHb4UaZ4vva
         ZzmtrmOet1758eNS8McIPOG8jV0S3fMDS+j5OFBiaOWpz1nfhb/9q5h8T2mtDkdQJtNV
         Avvelt19wIShnL3sCyp4njh2PM2x0LjI5BB5nK72sGU3kmNSbmF2K2fNufsnVjN4bVOR
         eIKtvgozzXacUAZx3UVGtUCISKTMLK4MJRFDrirbraA2nvwlCiYTlkXWx0mYyW+GjAPe
         E13g==
X-Gm-Message-State: AB4q+uEabOrfRSs0yiI3YdG1Mz6ypzI9slb/SC9E1gJEef94aJsO6HnU
	3gT0SHB8Xw0dSnC9Xe3IyO0t8qDS+Cm3o74qhivOEESh7G4dI0QVJk4=
X-Gm-Gg: AZFdTZeCLQxp03wicRp3MdHkNqcqI/KGpk0TistjDlriC5rlsTU1e3ffaxDx3Y2AwNv
	kRIsnjRHJ43y4RoMrd/4Qoe05IP/CscIqylrSnHTtGZF9uqNAgU5kNKKNdXb+p4F1df8vrohUFO
	npjS2kBO6qgKsg3O4qn55J1BqE7R4msYLBdvRa4PMsuJWPwiFpi3pa6F9wQ8QhUbE/34I6w/hbH
	NXi5MtUAQigiTDCAL3EzUXpwPkN+1VOsVywFf5o2N+bC0lIYf2xusoQY88E63HRWKJRMtjfZ0F4
	35ekVKnRE9ewrq+EHlD29SaYevGp89HLBVlSmKNqCbtwE1vJYVnXwS3dV1xWC0Z0W9VtVS3PVK2
	wXNrxHWo94GwCga9RDE0RygoqgPXcUbmL/guj2Xp1Fd+zHazjrtm1LosB04vRl6Vx5PWw0FgeAD
	ALYav+wbdTlCyf3ivAnkFBT/Mh3coCIlQd8i6XikO+rLleU3ZQ5GBMtd2p3AKvay4E4/K51K61b
	k+0fy1ma5mtpvQh/sRmdAGIH9+qHZnaWhaOG+3KpIC1JB+gXD7+/f62rHJx9Qfa/yg8W9bwVvtb
	QS7NSyF2RgPk16P40tPMP7X0n4tyXaN2Lhkq/wMdUjZrqJ2BwTr52rkYmg==
X-Received: by 2002:a05:600c:c167:b0:4bd:81fa:b086 with SMTP id 5b1f17b1804b1-4bdcf8d6318mr139846015e9.20.1798075870451;
        Wed, 23 Dec 2026 17:31:10 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc96c7b69sm88909035e9.3.2026.12.23.17.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:10 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: James Bottomley <James.Bottomley@HansenPartnership.com>,
	Martin Petersen <martin.petersen@oracle.com>
Cc: linux-scsi@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: Re: [PATCH v2] scsi: ppa: cancel delayed work before freeing on detach
Date: Thu, 24 Dec 2026 01:31:01 +0000
Message-ID: <20261224013101.2473215-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261019193349.1176493-1-tristmd@gmail.com>
References: <20261019193349.1176493-1-tristmd@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Tristan Madani <tristan@talencesecurity.com>

Hi James, Martin,

Friendly ping on this v2 from October.  Any feedback or concerns?

Thanks,
Tristan
