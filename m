Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797663468;
	b=ZaC/ymYd8sUzO7UiTpR3+wUP993b56hsl23iDEJ3L2Q6zfPBm9fb3Hv8aYcQyaYdULww
	 0q/XTdeesZUK/Oa8tOsBP6hGNIh/aYjZHDCdI+xoc2UgypuP0jyjXd/vA/uUzr/rpQ34R
	 zBTLPVBoQIlIpRt/FZP0TuyDkBfN7/nRNz6GQrQfoEkZiuzahnwd5WX6GesTQsEpZrVkP
	 VRxbczek+PCfnAkoOx37f9B+96kkMw8/HCNHFp0NEBfi581AVCRXR530f3JVZrH+dF+Xp
	 Wqfhcw2PYZaPZWeUJWOqWBi8gOMLHMw3ragPUHj19GYb95XwKCUGiFmOsuzeNquqUrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C593eB/7i8VbmmLZNfZ70u+ePMUrzDGlcgl3p3eSg2Q=;
	b=5MSsEDnjdez0TkRmsmCbg55uq+l0ekCnvpRIIAc4axOZcm/rJidq3zb46wm9KnhPJNbV
	 LSIV4yDgVDk3hExfzoOKeQd44uPccCxGrhhsAevTIBOeBy0+rFCoJuKsUBPydYsai8mE4
	 LNcCqbYZRoDOR1Vb4GcGsLUoBNhgux8CaSPmX10N/zNrtswrU587dO56EsWgH2ii+Q/3W
	 mlI4g6eP54JDR2blHKwmx3s/aAaXCmVF+yMG6OvFyFvpXWPgea0TbsCuAXU0JscalH+bA
	 ozNPz8bKEOiz6u5C+gRXPWVQqwkHcgAHjm8UWLGX0ezJf9TkUAo5s9jvkHI9vYFfB5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yh1lczvR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92470606A32D
	for <linux-scsi@vger.kernel.org>; Sat, 19 Dec 2026 06:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92470606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yh1lczvR
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b8e373b9e4so424437b3.0
        for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 22:57:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797663467; cv=none;
        d=google.com; s=arc-20260327;
        b=sWATJnCAlY5QyY3GKAxZOLlmnjC9xLdqdGVeGS6DEW38qYGsJ0o9jbJzSpk4b5vaVW
         iJOdbPQZaHSTc5+YbiN3EFeN1uIlTJ57rtq3R8QuL9p/CEpaT35V4xdVhM5vHsxCTuVr
         D0f4aN9ZKHLJCv1klYjoIbMgawV6SeReOIFEYQPuPmGT57fyL5dCOeljxqZUcgeaTQ+5
         bKWqD7MPNWFhmnboUS+Ra5PW50ykORa16/tuCZ/ZFjTrYx42GXiV+A4qUiIhVOZhMhxy
         Vg7/f5PKjGmfm0SJmy2MMeAjU6PPVU2h+kWaeOf5dtlT/MiuTWkrzL0OBETb5jTjXKY4
         r7xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C593eB/7i8VbmmLZNfZ70u+ePMUrzDGlcgl3p3eSg2Q=;
        fh=sjRPmQSzGzez7yFU+dzqfaYvxFaq7yHlGKuNvx1elGE=;
        b=gDAiF7/PvsQDloPeB6eqYCakWQyav88AIdX2d5HSheKIqQ+N742qqAi9V5gO8L3YS0
         bbuW1R/FBjd/CWMIbyDOJB0SSlLXNmpqTbfLXfbhvXny3FuXUXn4V0y9iMFq2HAyP/fE
         AE22Ozh/nW9ECQjb6FmPuPZcz1LM1/aJdRP1z0zC+jjth/5hoSYkZm3QESXJTF2iZmk0
         Y0OO70ZCd6nZSZ5cQK52Y7La5fPRmP6gd+ooTthxbIGwAeOBjQyF04iBxxdMs0QD+nAk
         Pcg9ZGpTKmN/CYtWp77MHF/gmmFu4Uu0BM23G4UTaQP0TUaTMvPPxzJ3jaL0WIdukcym
         bo3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797663467; x=1798268267; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C593eB/7i8VbmmLZNfZ70u+ePMUrzDGlcgl3p3eSg2Q=;
        b=yh1lczvRDQ/5TQkEWDITwsyEPAgfZL0PxnEOMX2GKHny2xEu8j/Hjwy4tIj38teuxX
         FBktCUgIUyeJJ26Chk6kcGYlv6ZfSk1KkkWRXpHmOyGgSUsvpaAmtmvPw3oufCFV9YXN
         /XIm7wEeVW7CndsJeE79Q5scqmVzX5SKReHJ3yjaLlTXgzZ9mG0NAE1bckfySpTxyEoF
         t/BQGxoTf9Pp5Ck0RJ0a+Wj7oBIbRQ78gFfWBTZytZ1X1sK/SiHJeEEeLuTV3+vJ/70B
         Pm5AFMjmEotN1Wd/S+mBWoNpo+AIAz+oWcwAdUdTvMejrY4pU4dbWWD4iYK0UG5dcxRB
         fiEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663467; x=1798268267;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C593eB/7i8VbmmLZNfZ70u+ePMUrzDGlcgl3p3eSg2Q=;
        b=daRuEMBXKruyR7Ococmu9du3cD9ujQKMMt5AT2wA69VFqvcfVp9VQpgvE7cm2fwjRC
         cc2hTgQFZ0aD+QN7o7ync10/x4mCM5IhYur6A6Y9Pemb1wZNi/IjVJ0NMeKgywqKtr2k
         WLPsOyAJ6/dvhphAGfLPdHrOmNge5dLTCDYJLDupjhU6AijbrLTnJZA03XyF+7QqOCMa
         8cULBhxhBiyMQ5AtFX0zprOQGmOsV4TDb5z82BbLBVqJzNnW+XpqJHdMWaBkxrp89on6
         lckMhnEIv/cB3GdElLaJUrG9W3HypTyb6idhupI+vMSVFrk9WwWRB7biWnuqZsm134Ja
         gZDg==
X-Forwarded-Encrypted: i=1; AL+hErHdPmss67ucu8D0I4Wke2zaeCPFec2YgrHvmkFYcyq/cqJHrClK0aFracyFLMzG33Bm5TYalkPTJlvx@vger.kernel.org
X-Gm-Message-State: AB4q+uHvjMXZc0pJ0ekGumbSQ2tuJ3v8M4yuuWSr6NG1/All2uwxCihi
	2AD4NjlRJy9Fk61U2mjQDF1BjVd3j/mZokChicUIEs9DidsYF5yNwQsGO5iftuLqv0VGEIw5vTS
	B7OsD7I4QHPfZWiyTTaAIv4kQZn7JVn4=
X-Gm-Gg: AZFdTZcNU6H7FAWUUbthiZAza2gtlHv+Q9vD7+tKIZHwKChT4wVXKCsvVsyTd685cQI
	WbxUnMkdI102f2xPAJB2dfP2Hz5v67Gl7ZRcHKtBwhiSov39aVlgyNcoS72vgFXv5jAsJ53HVfX
	XAJWPfI/Y1H7fLchEvlFdJY3b8Rl9yDDbr+fkH5sN22eIYsaQbHHUYkpdbm/6JaPut4TUuJvX36
	m9TjHXvbVxzZTGi9BRUJWrdRlapfSmZ42S008C3HC7WIdgeXZDXX90Mk27XvAl5C/t4OQSvm4t3
	JhweO6P/00GPG42QER/rhwD1uqAlU8ESP33haqPyGJ0RD0DqrgmuYPgsX8zW6nVaT7KnnZ90/ik
	/BToUP8YEp6KYuhelSYKups8Qd5uF2GZgr3NHlochOt68Ve1dcaxuJ42fPJ/pJt8jLz1kV6gUKX
	a+fhFabQ==
X-Received: by 2002:a05:690c:348a:b0:8b7:1e3d:ae63 with SMTP id
 00721157ae682-8b8e4d9d64cmr3013527b3.15.1797663467600; Fri, 18 Dec 2026
 22:57:47 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218144754.3482528-1-l1za0.sec@gmail.com> <SJ2PR11MB8369A9A98FF6C9748EDDFA94E15C2@SJ2PR11MB8369.namprd11.prod.outlook.com>
In-Reply-To: <SJ2PR11MB8369A9A98FF6C9748EDDFA94E15C2@SJ2PR11MB8369.namprd11.prod.outlook.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 14:57:33 +0800
X-Gm-Features: Aa3M54oiM-JEjrDVUTqAjK7TcZ51bUld-EZ1D6I45ZhEMrQO_HbmJiZl8C8L_B8
Message-ID: <CAAwbnpdMEBt5PwWSqnTB3VY2Q1-Av-9FLsUXFh64LVXOOhMCCQ@mail.gmail.com>
Subject: Re: [PATCH] scsi: smartpqi: preserve LUN count across rescans
To: Don.Brace@microchip.com
Cc: James.Bottomley@hansenpartnership.com, mkp@kernel.org, 
	Scott.Benesh@microchip.com, Kumar.Meiyappan@microchip.com, 
	storagedev@microchip.com, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, l1zao@zju.edu.cn, stable@vger.kernel.org, 
	Mike.McGowen@microchip.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 3:59=E2=80=AFAM <Don.Brace@microchip.com> wrote:
>
> On Fri, Dec 18, 2026 at 08:47 AM, Haocheng Yu wrote:
> > Keep the existing countdown when updating an already known device. The
> > count is initialized from the controller when a new device is discovere=
d.
> >
> [ ... ]
> > @@ -2128,7 +2128,6 @@ static void pqi_scsi_update_device(struct pqi_ctr=
l_info *ctrl_info,
> >         existing_device->sas_address =3D new_device->sas_address;
> >         existing_device->queue_depth =3D new_device->queue_depth;
> >         existing_device->device_offline =3D false;
> > -       existing_device->lun_count =3D new_device->lun_count;
>
> NAK.
>
> Thanks for the report, the leak is real. But lun_count is the firmware's
> LUN count, not a count of bound sdevs: pqi_sdev_init() never increments
> it. With the refresh removed, deleting LUN 1 of a dual-actuator disk,
> scanning it back in with "echo '0 <target> 1' > .../scan" and then
> deleting LUN 0 takes the count to 0 and frees the device while LUN 1's
> sdev->hostdata still points at it. Before this patch a controller rescan
> would at least reset the count; after it, the count can never recover.
>
> We already have fixes for this in our out-of-box (OOB) driver. They
> count the sdevs actually bound, separately from lun_count, and replace
> the single device->sdev pointer with one per LUN. They will go through
> our internal testing first, and I'll then post them as a two-patch
> series with a later driver update next year, with Reported-by for you
> and Yihe, so there's no need for a v2.
>
> How was this found? Was it Yihe, or a tool your group runs (fuzzer,
> static analysis)? Did you hit it on hardware with a multi-actuator
> disk, or by reading the code?
>
> BTW: four smartpqi commits from 2022 misspell Mike McGowen's address
> in their Reviewed-by tags, which is how this went to mike.mcgowan@.
> I've fixed the Cc here and will send a .mailmap patch to correct it.
>
> Thanks,
> Don

Hi Don,

Thanks for the clarification and for working on the fixes.

The issue was found by a tool developed by our research group. It combines
static analysis with LLM-based analysis to identify potential bugs in Linux
kernel drivers.

Best regards,
Haocheng, Yihe
