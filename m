Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798692140;
	b=mUAMKnrWR+cCtsLYBh8EtkIAnNHZCtpw5WfFkYUaE6Hvh44Zon9wiCjn4nd3HgqTjtaI
	 Z93UXFMQNgrWIo8OlkoCquIjDKr7TDZ6RZgRevI6B3ktY3Nbj1+2qLhw9IyXkKOC0BrID
	 6GM2QycfQf0UxiB+s/7DIKknid8sV3OBd60j8EVPVbac44suzS+/tR1UTvWnLdMFbSzaG
	 PPPqGz4dYi6/TS+jsuoUetoM3Hyv0nfkkURZ5K5EsuVI1fvunMlKpuiR7IDmvhFzNq5GB
	 N1RKmUe255SdxE0CM9LGZdfmKRFCMPXzD+HvD65IA80Ay8g5+xFSr30iY90ccbF1/zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798692140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=M3f2fRgg5FPsRcTdMY1Kohq/m+g6FWyMzVMnmjg07BA=;
	b=KWgvjtLxeWhsB+ZwsJKqchAaF4IIC3u4QyDuEhTMzfjsAgv3kCG9BhlEUabsmZWHU7tl
	 LsWff1FuJPyqZCn3QKRAal9/7WJ3NTPG1HL9y+TseHksH5xQ04TsD1M3/twrLOWZ5YksX
	 p4b3/i+lclw0UGd7F5SrwVzxSXR6czEXnoymk6m4t53INyf9f9dRn7CL1tVNK6HXTlUaC
	 48J32cTMUq1oFl1bjS+2d77hZxTV2E06zFrlC0XQfrk5k0wSlKcDmvltkAVaENQyVOWPv
	 /3DQ0FYqki8m1G6VjtcL9izkNSxPdEmHEWE2jyKHBSCL7AulAd7lidRIHvFEL2km1QA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GEdaq2QO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998C2606A31F
	for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 04:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 998C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GEdaq2QO
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-682570df1feso3409775d50.1
        for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 20:42:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798692138; cv=none;
        d=google.com; s=arc-20260327;
        b=lWK6gM3Uxe/+yrBkB8PwEsP2fXtHAY7jZIpmXZTzblH5EL6ZQvOpGk0vYT7c29b2dw
         c3I5hI9UPuhg1k5kagTdVEy2f6JvoYlXrGppipSHbucAffKprNR+JJmZ1sqq70jRrblE
         qDzdxqrvI8gRpzUp5N02JI6frnLF+8VurT1SwFIwPOV+lsz7CtwTDU0PWTqHLBNtmdXP
         PRxxVebfOdRDYvWdW5vP/PIXJsfYQX7Qz9fqlMGHo140y8tasbbYzp98Q0DIz/nkYmN8
         bFOa4nWXb0yLP8tyFyT5sFCaHjb9U5YPBRVkxFtyWpBLragAH1z3bDoR1YYE6f24BxlP
         0oLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=M3f2fRgg5FPsRcTdMY1Kohq/m+g6FWyMzVMnmjg07BA=;
        fh=m/itlkH0S4IYGOisA+4/q7WldK/gGevdWvWyvvXhciE=;
        b=jFKAqrbzhypKghQ4hCd0kN4ls2ClDIXec9ov0IiApT6n8tU6Fv2szDaJTO3MTyVUeI
         cebMbTH8iDzzCVvUfT1qNLppKsh51GJ3JZsCgrYVpuxArjfET1SLFherWq095YFpP/Wp
         Ou9kedgA892azxiM37EW9JgLkzfKEKJUU6+aweTm9d0Kott5PMuUKGZrHM9tWl4P1LA/
         xQ1z83ogiWAzLTtDkQNEZRpTdwaOnt3idnKc+Dy3DE90jAB1jeiKr2xsl7iUGNTIiyux
         A+R7E/Q1itbXCuBi8rtvw1wv7+dZz/IRRpU/YKZ5szdq7amsUCRayMIdHddBFM95TcxM
         saxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798692138; x=1799296938; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M3f2fRgg5FPsRcTdMY1Kohq/m+g6FWyMzVMnmjg07BA=;
        b=GEdaq2QO5boQo6EBwxP4dnjqDsbT1RQa75rDP8Qo7WIC+EuNJVUe+6Hggf4VDhGue3
         vJzug0Nhkv1dUmdiayDJrXGJAKN3/CX2px6VetUlU8o6xeSQ8UUK3HIyYZFhOU4bmamc
         KBiBA/EZwafR9YnX34/dGiv0J5rwb+3Etne2g8vN/b4f6T7tVmL/S2W0ov9K4tBCjU1p
         4ZZuSyNN3iwOWg3c1FC4bXw9474+Tj6kuk/kU5+qcL2/TlXnWfgQCJlAodWjOsVHk0uT
         bYbjxdFZxNLWXKTSG3KrsY2fUlzXh5tKOCmV74l10Em7FzZMkBUZVQxxRb8r50FprtnZ
         T2ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798692138; x=1799296938;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M3f2fRgg5FPsRcTdMY1Kohq/m+g6FWyMzVMnmjg07BA=;
        b=azEYHOt0GUb9S9lxOd7fS8YdoEvppYlxGh0m0MDf8g9p6tmmT7Ocw9ZqpIrU4Fuvc3
         UbRbPy0HVIl8tTCwOyzZfmHxVF8/NawOQ+QYyu9e2tG8+KpbBhLrYbsCnoziDRNfbmFc
         /pTd021pbSnmcB/+oxzJYaTRcru7CNRRDogDhqQqZeewcgDLIFqI7v7z6veJFrw7AyXJ
         kbXvt2VjTGQ6swdBaxlvoIv1ByxBaK31syYs+e3ySri7pTmqCMs42Eg3/wv0L44FH8Gh
         cJxlUTAkHNCx9rwgI8jZNa7jhmRtUf3WjMxA8lUAI9AgFvNMPzUAqowmdtOqM6LXY+kS
         eWlg==
X-Forwarded-Encrypted: i=1; AL+hErHdrx2lhkXYuo80k6lewPiDZuB+b8MGpms8ak1BgL6zaQRqt2W0uDTsRX5hZOWDqdKcxkFtLTFqaGpn@vger.kernel.org
X-Gm-Message-State: AB4q+uEzYXbsl0I55x/CClOKuy/7ahc1HZmK++olczhTNfLd0rpHA+6X
	PioKLCxWRWNUguKKXaoKghV4q1jpcXyImWITPXR04KoLcUxG1yb+2FmOEHIFXS4UHNu3isJcox3
	HhPkdkLerYEbDRCicR4wg7a0/sTPLiog=
X-Gm-Gg: AZFdTZd5XghWBJ3Qhe0E34zyWOWt6+P7iNdk8J/hS8oMhAlUcN2lb1zE4aTt3X2VEO2
	QX2/82TcQPhxjszCNMOqyloqGq6tfL0CoynQS9YSFtMttB7KpVizYPZnR6Me5X+8ttASgfG7S4m
	uq7QjC7jwsr957apPIqIVFy7Gkj20xfclsjFJIr/NMcjXNNmBLZzlhNELDnhMn3/ark1Izh5uQY
	G0+iNckWIdp63FdjFye/aBbVr+CQDeuVhBC0RSAA+1VH3IBYkbIn8AgVcE7kF5BQnHuIncJ5I+Q
	SEXWzKj2pAAGEuqTIbGzx3N/rxqP0CrG98hic04RnX7+PZDJO+ooiYDdT2i83Lm6SiKMiWJMIYM
	HipNWYRTjdfsuMPBGgSRaJ+8bKCOy3oARvRibLBD7H8yiMXOIT9dlozY0vNgXVTx9gqU9kMhPiX
	xiDX3o04c9P+lV4nr9CYN/ZPGWCYqZmSjEFcgsuppsVEDuYSkDJx7QXbpP1RfOEEzaNFeflWj5k
	qvH1o4RjkmdXgXhNRr12O/hOWinUOEA6qhMYDw+j2UFLw==
X-Received: by 2002:a05:690e:1349:b0:680:b7b0:1ae9 with SMTP id
 956f58d0204a3-6820ebb9c38mr10495121d50.101.1798692138536; Wed, 30 Dec 2026
 20:42:18 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 22:42:18 -0600
In-Reply-To: <440ea5b1-c68f-4361-9ea9-90623da8f703@gmail.com>
References: <20261224040801.486-1-luob87709@gmail.com> <440ea5b1-c68f-4361-9ea9-90623da8f703@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 30 Dec 2026 22:42:18 -0600
X-Gm-Features: Aa3M54omYJURNqKAGmjyzoPSivTlhElpGtVvvaNs7WBcsVSxy9rfCdGJX1po6W0
Message-ID: <CALa7h7HNj2skz745wWnxTZanDhPpQr3Nf1u2kkTQ6jcaZLyYGA@mail.gmail.com>
Subject: Re: [PATCH v2] scsi: target: tcmu: defer ring free on configure failure
To: =?UTF-8?B?Qm9kbyBTdHLDtsOfZXI=?= <bostroesser@gmail.com>, 
	luob87709@gmail.com, "Martin K. Petersen" <mkp@kernel.org>, linux-scsi@vger.kernel.org, 
	target-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bodo,

Thank you for the careful review and the suggestion.

I checked tcmu-runner's device-add path in libtcmu.c to see whether
holding udev->cmdr_lock across uio_register_device() and
tcmu_send_dev_add_event() (while acquiring udev->cmdr_lock in
tcmu_open()) would be safe, and it turns out that it would deadlock
normal tcmu-runner device addition:

- In kernel, tcmu_configure_device() -> tcmu_send_dev_add_event() ->
  tcmu_netlink_event_send() waits synchronously in
  tcmu_wait_genl_cmd_reply() for TCMU_CMD_ADDED_DEVICE_DONE.
- In tcmu-runner (libtcmu.c: handle_netlink()), TCMU_CMD_ADDED_DEVICE
  calls device_add() synchronously before calling
  send_netlink_reply(..., TCMU_CMD_ADDED_DEVICE_DONE, ...).
- Inside device_add(), device_open_shm() opens the UIO device
  (triggering tcmu_open()), mmaps the ring, and reads dev->map->version
  and dev->map->cmd_tail (faulting the ring pages) before returning to
  send the netlink reply.

So if tcmu_configure_device() holds udev->cmdr_lock while waiting for
TCMU_CMD_ADDED_DEVICE_DONE, tcmu_open() from tcmu-runner will block on
udev->cmdr_lock until tcmu_nl_cmd_timeout expires.

Regarding the reconfigure case after a configure failure: for normal
tcmu-runner handler failures (dev->handler->added() != 0),
device_add() jumps to err_closeshm and calls device_close_shm()
(munmap + close) before sending TCMU_CMD_ADDED_DEVICE_DONE, so no
stale VMA remains and a subsequent configure succeeds immediately.

Only an uncooperative userspace process that intentionally keeps the
VMA mapped after UIO unregister can keep udev->kref > 1 and cause a
subsequent configure to return -EBUSY until that mapping is closed.
If you would prefer reconfigure to succeed even while a stale VMA is
still held open by such a process, we could decouple the ring memory
into a small refcounted object attached to vma->vm_private_data in v3
so each configure allocates a fresh ring independently of any old VMA.

Would you prefer keeping the minimal v2 approach for -stable, or would
you like me to prepare a v3 with a separate refcounted ring object?

Best regards,
Bin Luo
