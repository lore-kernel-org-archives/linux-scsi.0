Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797995791;
	b=PXT+UeZHCbwgtCutZkwA1vCXSof0ViLVouu9pNkqKCWMSdAP1DvwOe31ogcSIAgqwPP7
	 a4lP4gD/Mi2WIJrjre2h45ytXh1fy4hvsToWENPwBU3H3vOb0eSxWiLRbg1xBhOl/df1p
	 yArmjaobprLG5ewpU5YUb0hPRiCuidk2ypJ7LwwgXr30rd+Ty+4Fsg7Dsixb1ci2s1H6E
	 O3+uoL9mjyk3EgOatjJIFcfsMbXbwZUypQzIPmgz4vpgqkv82+pdMTYSyBGBIPiWLJmEv
	 +G9WOoRYtbL7taMpu5SS7jREvRmxhZVeVDcgcwMaC7iOUm72BrKmuBEkpEzMZT2CW2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797995791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=t5m3jpTmnf7I1io+EYsNSklgEUvY8WgKQOFPOgnrMYk=;
	b=SU+42l6LyR0Ze9uTD9jlp2zQ7UGn1tzhSqhdJpx3tNPJICEx5XqNAkedAv/Hr9CQDC84
	 8fHykLK/YtsiqzPKI2RLOt5cjvJet2YVkn4kqov0TyIT1a8LqKZR++QhGaLNJr5EYy2Jj
	 eKYkAqNKZkCI/pQiUqJdjemT1WIEkpxwzMFXUtI402bkCAg+8YeXuVnDy1us4C5tEyFZH
	 aa6RHlLCVrRsRWPaEUT5xBpwXjpIORu7Y9CT0rZJPLBhHK86Xyxp0ji+mZragF3pD/lbS
	 +uihhuMB89Co/CZrznS5vExmf5/kAu8/1Bc9yjhNuSC4fO6ct92PQAIQZ5eTIfyRu1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RbfEwIlb;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3977D606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 03:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3977D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RbfEwIlb
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso869498a91.1
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 19:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797995791; x=1798600591; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t5m3jpTmnf7I1io+EYsNSklgEUvY8WgKQOFPOgnrMYk=;
        b=RbfEwIlbDgwJVfRVDqyByjIHmCVL/n2fhELyytj2cwDe9Wo6rOsAEnJ4uDlpr6J2Ci
         XKRReJd9kq6JhpjcjHpQ7UrGNQTVXOs8UDlH4pMKFLR8W7R/DMi6Im9MMsjV6nnVeFRG
         LNhWUwJ2paLdTctkJ97EfFQWFOXR9X+VX+B8qS3Afafn5255StmAbArvciALNR45Xn+C
         LbjWDOZh5VFXGP+Qlb18FExd2qRGWQjmkhJO38QrMK/F94uZ/AR9x0qZmlC8ptwfrSnb
         tCNQFXVymLlOIUvsVy2npcLX+/4tfBfIECC2BVSaz0XPClOhoW4HZNH1bPo8E614iaZs
         l7tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797995791; x=1798600591;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t5m3jpTmnf7I1io+EYsNSklgEUvY8WgKQOFPOgnrMYk=;
        b=uzLdyTALInhUqVdtRtIpcbrjCPtejuAwgFMQIeWSHtcynG8+5jJ5stQ6mOSoO9cqwv
         oOf8nZckb2J+awYcVF+r1Z0hCsfmHgg3xDSujCXbfjzCPrqsTZP9ssLycatdKvRc4bgV
         oTdgbCh8REzV7xe+jIvVmP5K6TBsmq3Jic3IITfQvQtH/ePM5dohYGSdUJ6x9V2U+tai
         EvWFLYjjCJomsKV5NoP17YA38NBIvgUshGxKVYTchklwfd1Fe/XFO/lwVFjFOd5ANUnx
         L1JONFHCuvb3DniRIE/OzV1hsXtLLn/8ltX1rKsVrppEonyZMl0f7s1hj4Vgv9oGRlSz
         Y+eQ==
X-Forwarded-Encrypted: i=1; AL+hErFOw9+vIq4/dnNgxzfpjpO+j0ilawWFjOHUMS/L5eHlrn4lcGcag0lMq865z+GwSjBgbZgR0WSK0FXx@vger.kernel.org
X-Gm-Message-State: AB4q+uEKxwyJ1hqPqIgYrzX4JwoTzo/ORlhLxYweSI32jKcR8W9s457h
	yyHPN6tpc1zdAQouu5LC3qDTkHoH7/g9uSmI8BLGfUrcrLLjYCfBROZd
X-Gm-Gg: AZFdTZeDf52c1VnkPzXhpKGTJx/vCiULpZo2/9Lk755l87W2b6ulGdXLe1HJAo5SsoS
	IPw9hDlMrMC8KDiv3l9WmQkDDag8kP602taJl+JuOHnw7EVYllBBYplYEcvIgI6PQQ5EG5jC71h
	e78sDrvsXW3mK3hld/i1j7iPJu2qI2fiMP9cKw0QTIcvC3aWSR2M9Gx0+e5NEnPp+VM20U2MYdZ
	Xjfwyok78Ukwc1/W1+i8nOg9SR4VIacNRpd1hw93GsY7iHnHOxDw6y/OHvDrxYVGq+azyyYN1Lx
	Rk7rCfO1aLuIfY+GxzC0i+iuJV/Amu8hCrYQe0I1zo5wSylUFjgVTTLytIQWnAp2gAlt2+joZZg
	c9V0THJwD6c0D0lk9fVIRkA/1FO5WODffsuOlqz/mOvJP6L3w5C9j/8GhxFhzEsxD7clsgl7Xn1
	rA29J5dmj28PxlArvGRlGCvVNFPYkbcCBEx6QFt3wYrbsDukh9WkCJK/VZkNY3RbDqaOGWbhGix
	oXsXj1gnJTTKQeBG/1sHkGpz/wVJMyPVh4FKlVasKiaO4P7cEyiY0dELqIRkc983GXY5IZ0qGdq
	W8KJS3xvnkh3l/WJicClEK6VrOqXYYIHotjuqSn/Q51iNgSFPjCU8oPAuUxZNuuy6A==
X-Received: by 2002:a17:90b:1c09:b0:3bb:8308:2d47 with SMTP id 98e67ed59e1d1-3bbbb438c24mr3898704a91.10.1797995790569;
        Tue, 22 Dec 2026 19:16:30 -0800 (PST)
Received: from jm-X870 ([2001:e60:112c:7e44:d170:748f:54de:f870])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3casm9555405b3a.16.2026.12.22.19.16.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:16:30 -0800 (PST)
From: Jaemyung Lee <ldc.jml@gmail.com>
X-Google-Original-From: Jaemyung Lee <jaemyung.lee@samsung.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Bart Van Assche <bvanassche@acm.org>
Cc: Jaemyung Lee <jaemyung.lee@samsung.com>,
	lsf-pc@lists.linux-foundation.org,
	linux-scsi@vger.kernel.org,
	linux-block@vger.kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Avri Altman <avri.altman@wdc.com>,
	Bean Huo <beanhuo@iokpp.de>,
	Hannes Reinecke <hare@suse.de>,
	Jiang Jianjun <jiangjianjun3@huawei.com>,
	Andreas Hindborg <a.hindborg@kernel.org>
Subject: Re: [LSF/MM/BPF TOPIC] UFS driver architecture: defining block and SCSI boundaries
Date: Wed, 23 Dec 2026 12:16:22 +0900
Message-ID: <20261223031622.197626-1-jaemyung.lee@samsung.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026121929-emboss-arrogance-86d4@gregkh>
References: <2026121929-emboss-arrogance-86d4@gregkh>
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

On Fri, Dec 18, 2026 at 07:17:58AM -0800, Bart Van Assche wrote:
> Below is a summary of the problems with attaching a standalone UFS
> driver directly to blk-mq and bypassing the SCSI mid-layer, ordered
> from biggest concern to smallest concern.

Thank you for taking the time to review the code in such detail.
Your comments on recovery, sense handling and what we still need to
test on real hardware have been particularly helpful.

RUFS is a proof of concept for a UFS driver that uses blk-mq directly
while keeping the SCSI command and response semantics required by UFS.
We posted the RFC with only basic I/O working to get early feedback
on that design.

We focused on EH and PM in the proposal because I thought they showed
most clearly where SCSI and ufshcd have to coordinate. I agree that
the deadlocks we cited don't establish a need for a separate driver.
Your replies made me realize that we need to look beyond EH and PM
to judge whether a transition could be worth the cost.

On Sat, Dec 19, 2026 at 12:53:02PM +0100, Greg Kroah-Hartman wrote:
> On Fri, Dec 18, 2026 at 07:17:58AM -0800, Bart Van Assche wrote:
>> - Block device paths: moving away from /dev/sd* (and /dev/block/sda*,
>>   by-name symlinks, Android fstab/vold, and udev SCSI rules) to
>>   /dev/ufs* breaks existing userspace and boot configurations.
>
> This alone should be a non-starter.

I agree. A kernel update must not break an existing system.
If the block device paths change, I don't see how we could preserve
the full userspace ABI. RUFS cannot replace ufshcd today, and I'm
not proposing that we switch existing devices to it.

The experience with ub shows how much of SCSI we might end up
implementing again. Even a successful transition can take years.
The old IDE driver and libata supported many of the same PATA devices
for over a decade.

If a separate UFS driver ever proves worthwhile, we'd still have to
preserve the existing userspace ABI on deployed systems. That could
mean maintaining ufshcd for a very long time, even if new platforms
started using a different driver.

Given that cost, shouldn't we start assessing now whether such a
transition will be necessary?

On Fri, Dec 18, 2026 at 07:17:58AM -0800, Bart Van Assche wrote:
> Linux requires stable userspace ABIs, and UFS has a large deployed
> userspace ecosystem (Android, ChromeOS, automotive, embedded):

The more systems depend on UFS, the more careful we have to be about
compatibility. I think that also makes it worth asking now how well
the current design will serve those systems as UFS evolves.

In the original RUFS RFC thread [1], Bart Van Assche wrote:
> Huh? As long as I was attending JEDEC meetings I insisted on using
> commands already standardized by T10 and *not* introducing new commands.
>
> I do not want to give UFS vendors the freedom to introduce new commands
> without coordinating with a standards body that has more experience with
> the introduction of new commands, e.g. T10.

I fully agree with your concern. Vendors should not be free to introduce
their own commands without coordination with the relevant standards bodies.
We should reuse existing T10 commands wherever possible, regardless of
how the Linux driver is implemented.

What I would like to discuss is the evolution of the standard itself.

UFS 4.1, section 11.2, leaves room for UFS Native Commands but defines
none. I'm not suggesting we implement support for undefined commands.
Even if JEDEC defines them, that alone wouldn't justify a separate
Linux driver.

But as UFS finds more uses beyond mobile devices, I'd hesitate to
base the long-term design of the Linux UFS driver on the assumption
that JEDEC and T10 will always evolve in step.

Given your experience at JEDEC, I'd be interested in your view on
how much effort it takes to keep the two standards aligned and
whether that will remain practical in the long term.

Even with today's commands, we have to decide which layer should
control what gets through during recovery. Normal I/O can wait while
the SCSI host is in recovery. But if the PM path holds a lock that
recovery needs, waiting for START STOP UNIT can cause a deadlock.
ufshcd sets SCMD_FAIL_IF_RECOVERING so the SCSI core can fail that
command instead of making it wait.

When ufshcd sends a NOP OUT to check that the device responds during
recovery, the opposite is true. The command must get through while
normal I/O is stopped. ufshcd uses a reserved command for this and,
after quiescing the blk-mq tag set, reopens just the queue of the
pseudo SCSI device.

These are reasonable solutions to real problems. But keeping UFS
under SCSI has a maintenance cost too. As UFS evolves, how far
should we keep extending the SCSI core to accommodate it? Is that
the best long-term approach for both UFS and SCSI?

If we eventually do need a separate driver, how much harder will
the transition be if we wait until then to start evaluating it?

I'd like to look at that question now, together with the people who
have built and maintained UFS and SCSI. If we can address these
issues within SCSI without adding unnecessary complexity to either
subsystem, I'd be happy to work in that direction. If we agree that
a transition is needed, I'm prepared to do my share of the
development, testing and long-term maintenance.

Would you be open to broadening the LSF/MM/BPF discussion along those
lines? I realize this may mean rewriting the proposal, and I'd be
happy to do that.

[1] https://lore.kernel.org/rust-for-linux/94ee6bd1-8126-4a99-9b9c-d58e16fd9d9e@acm.org/

Regards,
Jaemyung
