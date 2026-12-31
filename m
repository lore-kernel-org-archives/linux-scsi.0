Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725384;
	b=dnxJg06pwWvkBs0OjeHPAC7RQT8I0AizSSEfzkXoFBXXVWvsDElu/FSvj6RgTgMfeS2U
	 KkeBRnsS0Ngp+VPLO/21hcybLVqJmIAl6z25nKPG6QtxFESG2qmZ9G8rjJTURKtwMrOW7
	 E8U2t+egtEblShX2x8UFeAnjNOg6oyjV2Fdc9lRgOVadEI2+IqIkiGm4KmgmGMoiilfu2
	 WG9Z4yESk+jGvYRMctj3OKW2wHfIPulnOqzcjyBCtKECBtw/A5CYZ3uqF2ifcydrcwitO
	 5fBZxdyzy8MMLe70BotdK9X6F4h1VzAR+gEwK3abyaqjgDJzX5JTVmN0WtTiX1NxVnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uwMEjG/JMmZ92vkL1nmjHTI7yf9fK2mxuHQyDDEy5As=;
	b=UezFhmvPI47T7WwhEYdRO52igilgHJKLaHqGfs4BuZO7vfpSm4QJce0pNB88EQz8gLck
	 7fPbYO5FIVWz9HWfXNz06ve0woToxbTOynTOWl01Q5AXmcNXJhmQEiAqKNH8oV0s8t7Lv
	 N4m1XrpBG5zoTiljS6t6RRM7KXrr31Au5wA1ip+0TGMPDzQaM9pxhdZkF5o/Qo/bAJxxZ
	 uDLMlruKkneZjouKNJ0Rgfx28NASxENuzrNgffvfEIOMH31ObW9c5oQAQOhvNyOqpOZdt
	 B2GmcgM5ROtZ2JFu7Ia57huQhJ1u1APJMRR2MbcxD5WIeO5sCgTGwdztBF5oQYuEc0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g9SZZi/r";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9151606A684
	for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 13:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9151606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9SZZi/r
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so56159655e9.0
        for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 05:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798725382; x=1799330182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uwMEjG/JMmZ92vkL1nmjHTI7yf9fK2mxuHQyDDEy5As=;
        b=g9SZZi/rmNLyETxi8SewLiZmRuCHoInqdmupULDc4nycEtCHkAke9GnOxOx790lI6o
         o2MQ4L7Djj+B/aDwQwD/q9LeqTolmq5EbYLx/DUi3GILpJWcu7ziBViY/Xz7KLu8Yl4F
         1yl/KAu0KNUWmQMFtZ+w2FR2xCSrkMti9LNh86fSO6Vv6HATnbZBHM7faFZ4UGqdNMV0
         KxrV7WgOR8BHvDQTmPQh63B6iloB0Sxj3ozByHRl3Iesm2yHnMLTSx1ktEYget/y5xp5
         8ZR/UEjK1nrDRKtUzS4NrFPMWjUd9XpyCy842kBHpvYYl3XwIE4Ul5OheppDLlsfYM/P
         gsHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798725382; x=1799330182;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uwMEjG/JMmZ92vkL1nmjHTI7yf9fK2mxuHQyDDEy5As=;
        b=IuiK9mff9UL529rgy9rLyNHhBRbTuz7fF3bVkJuJvx+LNXB5iVem2CcyGFYwWa0M+y
         vfCKzaxmbRdsvqDU9ikRwFWIYcifwrfeSWiOqo5+ovNzaSrTgZnvuc+Wwyksfslc0LPa
         pcNuSZHT+bSbjBW1e0nkYaZiK9pej5maAiNrnnO4tpU7Mij0hRmGg31XyLJZjkWg1rYf
         B0AQxQNk0GAYXhxG87ytvS5RSXz76HyszK6pgKh8m8OLmgWCmAzm6y17WdJEfbOGGx2q
         SQ1y1xCNKXajVLcQr780KIaoSyxoozUCuZxaf0hJgfc7dorWD7BfW0pfOoCXnb7we2bn
         DsiA==
X-Forwarded-Encrypted: i=1; AL+hErF9isi/JzF10uEGalMvNMnuKAfHoIgb5/l9wZlL9J7LeXjocpjrmISo2J19ZRUm0uvMN/3gPMznGGD/@vger.kernel.org
X-Gm-Message-State: AB4q+uELNQoR4FUwYZCafTPMAWbN7ITdvKLdokGtFgsNFa2QQ+QOWhpy
	9JnE/8SzOd0YUTqh2OA7uJUIznZ1hF8ilU9G4hgqkFbfz2+qxmESthib
X-Gm-Gg: AZFdTZcPTBAA4nLQKC/CC6B9qvPG6vX/YSTOEnaMXk2rfu1eruu7ma1uGHBIOJtCtVO
	wUQxK1ibpflrKfOhE60eqITojOhInLUbpxPjakuSKzaHv/ASMlwkEhY6qGPoxSjc3WEJzjq79wm
	rGzGRItLWnwdnnneuemrhx3wGxxds9opJDvJI/G+7Vp0kKH609k3T4zgsx8W9VWnNlarONIuihS
	F3A1jmmMFAdyemtlN9xGGqj2o/QMWBDOlbkSEyUK9OJ0CfD6/ZzNGboEoyrRGb7u03mXAB5UXsp
	P9B+vyXXnAjfOPk0g2O1VuQzrJu7T0ZHvX9vGGMBXEyPmP1S+l6lvz7wnpjKF9bqaSa5hh93J/F
	lBsyi3aMvoAuMlhDUTCFa6x9o3mND2ioeKzp9eBjeQ4/p8M+xqwT0150mC2Y/YoISqJzAr2sjtB
	ilkOD9ZqvX1vsRQu/8rzveIFUy/51LikzU2XFMunlrd808sXr61LkopYxljamGaSzGiUpiEdWV+
	5hJ4ALd8BwJN8inUQzVN9C/3StI8lAJ4gIbIqNSFD7XMrIKHLT5fKKrX9L+bbg0N5gc7ixwZ6q1
	/Psi3E2fnS3I2BPDmfOhn9a1c0+hgS7qaZ6SWFP6ORQVF5WM8U/jqu+Ci6AXGHiNMBWrJpWZI8C
	Tjv7RFWhaXcyIhDs+WiR1+H9Isw==
X-Received: by 2002:a05:600d:82e4:b0:4bd:a1a5:ec5e with SMTP id 5b1f17b1804b1-4bdcf8de21cmr473081655e9.29.1798725382009;
        Thu, 31 Dec 2026 05:56:22 -0800 (PST)
Received: from ?IPV6:2a02:810d:7e08:8800:e7d2:7dee:80d0:68c6? ([2a02:810d:7e08:8800:e7d2:7dee:80d0:68c6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4456d0c0sm119345295e9.13.2026.12.31.05.56.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 05:56:21 -0800 (PST)
Message-ID: <0961a74a-2011-4c10-810a-050ef7037c00@gmail.com>
Date: Thu, 31 Dec 2026 14:56:20 +0100
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] scsi: target: tcmu: defer ring free on configure
 failure
To: bin luo <luob87709@gmail.com>, "Martin K. Petersen" <mkp@kernel.org>,
 linux-scsi@vger.kernel.org, target-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224040801.486-1-luob87709@gmail.com>
 <440ea5b1-c68f-4361-9ea9-90623da8f703@gmail.com>
 <CALa7h7HNj2skz745wWnxTZanDhPpQr3Nf1u2kkTQ6jcaZLyYGA@mail.gmail.com>
Content-Language: en-US, de-DE
From: =?UTF-8?B?Qm9kbyBTdHLDtsOfZXI=?= <bostroesser@gmail.com>
In-Reply-To: <CALa7h7HNj2skz745wWnxTZanDhPpQr3Nf1u2kkTQ6jcaZLyYGA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Bin,

please find my inline comments below.

Best regards,
Bodo

On 31/12/2026 05:42, bin luo wrote:
> Hi Bodo,
>
> Thank you for the careful review and the suggestion.
>
> I checked tcmu-runner's device-add path in libtcmu.c to see whether
> holding udev->cmdr_lock across uio_register_device() and
> tcmu_send_dev_add_event() (while acquiring udev->cmdr_lock in
> tcmu_open()) would be safe, and it turns out that it would deadlock
> normal tcmu-runner device addition:
True, I missed that. Sorry.
>
> - In kernel, tcmu_configure_device() -> tcmu_send_dev_add_event() ->
>    tcmu_netlink_event_send() waits synchronously in
>    tcmu_wait_genl_cmd_reply() for TCMU_CMD_ADDED_DEVICE_DONE.
> - In tcmu-runner (libtcmu.c: handle_netlink()), TCMU_CMD_ADDED_DEVICE
>    calls device_add() synchronously before calling
>    send_netlink_reply(..., TCMU_CMD_ADDED_DEVICE_DONE, ...).
> - Inside device_add(), device_open_shm() opens the UIO device
>    (triggering tcmu_open()), mmaps the ring, and reads dev->map->version
>    and dev->map->cmd_tail (faulting the ring pages) before returning to
>    send the netlink reply.
>
> So if tcmu_configure_device() holds udev->cmdr_lock while waiting for
> TCMU_CMD_ADDED_DEVICE_DONE, tcmu_open() from tcmu-runner will block on
> udev->cmdr_lock until tcmu_nl_cmd_timeout expires.
I don't see any tcmu_nl_cmd_timeout. What am I missing?
AFAIK, the only way to solve this hang is via reset_netlink module 
parameter.
>
> Regarding the reconfigure case after a configure failure: for normal
> tcmu-runner handler failures (dev->handler->added() != 0),
> device_add() jumps to err_closeshm and calls device_close_shm()
> (munmap + close) before sending TCMU_CMD_ADDED_DEVICE_DONE, so no
> stale VMA remains and a subsequent configure succeeds immediately.
>
> Only an uncooperative userspace process that intentionally keeps the
> VMA mapped after UIO unregister can keep udev->kref > 1 and cause a
> subsequent configure to return -EBUSY until that mapping is closed.
> If you would prefer reconfigure to succeed even while a stale VMA is
> still held open by such a process, we could decouple the ring memory
> into a small refcounted object attached to vma->vm_private_data in v3
> so each configure allocates a fresh ring independently of any old VMA.
>
> Would you prefer keeping the minimal v2 approach for -stable, or would
> you like me to prepare a v3 with a separate refcounted ring object?

Maybe I have yet another idea how to fix.
Unfortunately my HW for testing isn't available at the moment. I hope to
make it run again soon. So I'm sorry, but the following idea again is just
theoretical:

Assuming nicely behaving user space does not access the mapped cmd_ring
after having rejected ADDED_DEVICE, on configure failure we could use
unmap_mapping_range before we free mb memory.
Then, we have to make sure, that further accesses from a bad behaving
"old" userspace do not fault in the pages again. To do so, we need a way to
distinguish page faults coming from a "new" userspace (during or after a
further configure) from attempts coming from an "old", still running
userspace.

During tcmu_open current code saves the struct inode pointer in
udev->inode. After unmap_mapping_range() on configure failure, we should
set udev->inode to NULL.
So udev->inode is either the latest pointer from a further open after new
configure. or NULL.
In tcmu_vma_fault I think we can retrieve the inode related to the faulting
processes open via vmf->vma->f_file->f_inode.
After uio_unregister_device and new uio_register_device I hope we'll have
different inode pointers for the "old" and the "new" userspace, making 
it easy
in tcmu_vma_fault to reject accesses from "old" user space.

Does that make sense?

> Best regards,
> Bin Luo
