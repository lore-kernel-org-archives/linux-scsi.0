Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797984228;
	b=DmcHXTV4GNU/9EhX+oyVD9u9MnAfHuWIXSzAAe8CLWO3lMsPIdcuQ6qUK7+f3mifrAjp
	 NJpaROkR/u4YoUTVORzneXNu0ET2tSn7C90s7JgZXhgIjZ3YyB4WRWVIy6IFBmN6/mWZh
	 0aQA44vy7CUjiXuK3gJ2KOL9SES/CRKmllK61KXF4LbeLBP01RwizQeSl5KSK6+rUwV2a
	 UpByyOA5SXkRQsgRYMLSOw9fRAbD4archpNbtM/QOm9tjUgtQGC2jyf5lO2JKTdFObqny
	 sRepA6tQO83lJlNfufznXkAr2KfiNoT6aFtgWqRX5kXzV/ttcojAHpEf4HZu1vEH0UA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=tVFt4MKtwDSuWwHZKW6ooi+cYUYzm3/XmnQppH3CETE=;
	b=eJzG/nofLEyUGMhf+ksB+qgFpeAjeNES7HYdq4Hsb0h7lAgQUL9nofafyclQCqcetSHm
	 tTv3kTFiXCNAj9zJe81yqrsEVqZgfrKU6MQS2qe531wDGmJj0dl5GVbbV1R1hegaiy839
	 mKWeRWXs6XCd2RKXKeavzMRMpJ6XJ8lHw8PBAhO2iWZt6FOoCABTMa6bhIW3bNv2iA7jT
	 v6rW4bX9Y2Ot56jCNuirNs30+k3Br4peyjSU46iJaRRFMB6EaoxQLclARe4CYBPscyQX2
	 68lUvYRmI9mzfaVVDm7F54p2s/Lov+miQNl1YLs0WhD+IbJV9PT4WgO23+fleYhfyrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vs4C4PQV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 784BB606A333
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 00:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 784BB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vs4C4PQV
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6d155ead749so18375a12.1
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 16:03:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797984227; cv=none;
        d=google.com; s=arc-20260327;
        b=oWnn7sFAdhs5ifENPJjIPwGDaTv8APR5PzwikvRqPWaMH8vifp7ZM+ZDgIFIuboHUX
         4T//x5qeP9Xbj2nUHtOAzVzaLEmIFN5ZV6/eC+CaoIwHWEWAtYlI2dNI3sfRBuXM18X7
         x93sYlKRGW47OMJUW3+dA44RFEyN/GjtTL//HRiSenT8gtRxdfGKb/YQ3MeXJqJCyyuV
         zYF8cyq8qkkXLiAz0fd49oXJMC2Nu3qbyLKdKeJUd/fGHtfGm8PYIwyv97mc3zmb5KQk
         AkNd7eTPyn3c0lucDzv64TiaN7W+HbmyKVAeV29H93g6WsRunHGfTUVYjwQjvSI+Mbjy
         1ggg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=tVFt4MKtwDSuWwHZKW6ooi+cYUYzm3/XmnQppH3CETE=;
        fh=URzWmOd/XOeoQ8w32YEfkAOqHeW7j/XDfYEYarSJmPc=;
        b=aFigcyW080ZVaaGwg/l2ZL6JK2uzjMOV+s2iqf9GQ53umO5urV5nhySg2fFPiEBp5l
         c6IeCUUjmrkKzFuNVy+otvcRDk2KYCEgKtDG5ZlBqjP9PI1wIQdHMsCKXhQ5wa5Wm90s
         594Ci3J0OWocrH7/wm5HksDjya0MYdm2M4PHb/xx9jCPNsWIKzaQ3h1fZ4D8ENfIidbh
         uVEbdww3XiMh0wYZ1A8xAtAM6/Zy5vtBQjrFCuVw7eHGwVRkq8yfGE2yLCt8KcjDLIBU
         uaOvip+eKVmkSYLRXR3Wv9OtOZE0trz6JkYQwvrBTOu81sUGSSh22J2x8Lb9TJQshxee
         Zlmw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797984227; x=1798589027; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tVFt4MKtwDSuWwHZKW6ooi+cYUYzm3/XmnQppH3CETE=;
        b=Vs4C4PQVrM4FTRuwImooqpEmSq+o20P8RDqogmsfQloqLI8dVkU963efJFcC6TTbx+
         oNH641bdIJvHlWj+dN1/L9Ris8TkpXqShpg8BLQ36F48qh+c2lHGkeoq6ExK4MuRcUml
         8xcfqhXhKC/Vs9HubEHb66RbOJ1zixKqocI64Qt4HCCPmyiLXKR4xn5tY0nwGUwoqtMa
         uBfNYc+/Fbxyd4JZ2FDc15ENWj1n2IdqAwyXoqkxm9r0FKIXFyxKtoL3smrkvNQaqLkZ
         Xecb/GWXeZjSeKJC1CL4eJ/ahzXJ2uRMImSbLq8PzJQfIr2K9kcI1ANA0LsnUdtvx+WI
         xqvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797984227; x=1798589027;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tVFt4MKtwDSuWwHZKW6ooi+cYUYzm3/XmnQppH3CETE=;
        b=xM04YJFrklPxXKI8MfBywcy5r4EpDvW3+Z88tAovki5x4ivwTOXhg+28OI0cedCjEU
         CbOAWj9atD4CQCssPItf/iSwD9n8xbfQP6ge7i6LKRwW3msqTaMnYfrmclP2OKxF9/Tm
         DT+nMlxFmQMH/QBz/lRv6fGPe5xyzFahFUqiMtG4LN5O6WIdT4SryNRKLQSx03WR61Jb
         S2MsSur1e/8MRXVkgODyvucm2kYpexrw4PW7962LnrnCmmjlO4PANZ5EC6R330OwzcSw
         DuYJaH/1/fv7+S4FgctX1wyyJ5TYNElm1GnZwD4I18IogTF4al47C6Tk1HmqfPtaJrNL
         PoMQ==
X-Gm-Message-State: AB4q+uHMshknF1L6uxKMPs22gj753YGmu3Dvbz8ydoILZkwLUsTH292W
	gNR/9ilS1ypbJSG2Nx779kUeSe6bKR4keBupUzNqN7ca2mZbcWpzm14g4J3zOBuqMGSjEPMDIwf
	KKsVCYVbCkEWX+E7qgl0JcNiS/169MCU+k4/5sGHf
X-Gm-Gg: AZFdTZf4fJvbs5tGobXfGLrvWectdpPirt+zGwUkeVgEeWlst48XYKE/YnIm8MCJ3E6
	XXq9ckOhZJPFmni61w3UV15ZOlE9CL72xKbrjLTcuNVAAyACsevsLhjrsqofghyy2h+ZxJsni13
	Xq66mSZItim9v8//N8i+pxsNf5f1B6qwFCv97EqA1Zakf6jJQv4Hr1Wveg0MVbYDWuiaP26XDmQ
	Vv47Fw8bSFZdJOZrNrKZ5vmGl+WIpV7kabU8AeUFrQsCbGhM2sOp/p8jz4dbG6crjRBxyHLUylY
	IGMmEqWCpP0ctyrz+lb31S8GsgK2Lj6/APjyU5vvQFpuJD7XLlv+HQOBtxqwGYfgOfSZbTyrL+p
	JroaImrGjzzdg1hdgh+unf9lT1jbrZsOsRS3jbZGpM8NYZ+MscAxs1+IO0Q==
X-Received: by 2002:a05:6402:1ec8:b0:6ce:f23c:14c9 with SMTP id
 4fb4d7f45d1cf-6d2b2e317damr100142a12.18.1797984226222; Tue, 22 Dec 2026
 16:03:46 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222122110.689729-7-powenkao@google.com> <71ede451-993f-4bf2-8f5c-0abce0166ae5@web.de>
In-Reply-To: <71ede451-993f-4bf2-8f5c-0abce0166ae5@web.de>
From: Brian Kao <powenkao@google.com>
Date: Wed, 23 Dec 2026 08:03:34 +0800
X-Gm-Features: Aa3M54q1w5xaELrBtQbCE5wP4IsL1m74xSRPGOc2cmyVusl5CAYEbrdEg7KNi0k
Message-ID: <CA+=0d2bv+qLxydNrRU4bVhNfhJC1QVyg3k5a-=Uz41c4UbAceg@mail.gmail.com>
Subject: Re: [PATCH v2 6/9] scsi: ufs: core: Stop EH work during ufshcd_remove()
To: Markus Elfring <Markus.Elfring@web.de>
Cc: linux-scsi@vger.kernel.org, Alim Akhtar <alim.akhtar@samsung.com>, 
	Avri Altman <Avri.Altman@sandisk.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Can Guo <can.guo@oss.qualcomm.com>, 
	Chanwoo Lee <cw9316.lee@samsung.com>, Hyeoncheol Jeong <hyenc.jeong@samsung.com>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, John Garry <john.garry@linux.dev>, 
	"Martin K. Petersen" <mkp@kernel.org>, Peter Wang <peter.wang@mediatek.com>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, Randall Huang <huangrandall@google.com>, 
	Stanley Chu <stanley.chu@mediatek.com>, Stanley Jhu <stanleyjhu@google.com>, 
	Konstantin Vyshetsky <vkon@google.com>, stable@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 13:52:44 +0100, Markus Elfring wrote:
> Under which circumstances would you become interested to apply a macro call
> like "scoped_guard(spinlock_irq, &hba->host->host_lock)"?

Patch 6 carries Cc: stable@vger.kernel.org # v5.12+, whereas
scoped_guard() was added in v6.5, so avoiding it keeps v5.15 and v6.1
LTS backports clean. Does keeping plain spin_lock_irq()/spin_unlock_irq()
here look appropriate to you?
