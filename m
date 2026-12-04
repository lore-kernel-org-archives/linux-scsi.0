Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796355830;
	b=BNCcplGCKJfEw/fFQJRpuUZ6el4dO0yH5wqatGw+v+hK6ThKiocrTyTk1LdB+X+HucqC
	 SQaV+tKIFwN00M7HFzQf03phaISM2Ru7t6eD9k5H7he6LTTZSrDN7nh0E8AlCW4DAcs9S
	 ChIO7Q+Zd1V4bP+lgeWp7sRGVoeQ9AxjcxFovWGXCZgr3gEVx2lxFQkR2n0YkBluxHXeY
	 n20PuMxzqA3kesdjac8Q0Oqg43VSjB2/21YX86pR2EHQ0rqAQJLffddtlYU6e2I122Ug4
	 G9YG87DZMvP+mCOHUUqaM1wqn3EhjafzQZ3WHbfL9mwc1nmt/5+RWQlp6Jz8vaGsB6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=wXcQbiVaSnt2PO08DEpbA/S8Ap6n5J3LllAkkl9El18=;
	b=BhcDvzaHwvOPF6lqcZnYVapLnkWE983tOP1oU04r17kA9uHaBZie7zivJDUGnmvTSK+t
	 RVBRmR27JmzurS/5Akp/zBv+mL1Fz5gCo+uZmH7y0IN2nBmgKpeyrJQ+SkLkjLa/k52M/
	 w4rha+dYYihMbnpYofjmhyABC8a/C0Jtn7Qa7UUhTAQQGlL9LW1/0+xiPFdHsjLVoF9iQ
	 ZVOwbwYwtx2r7C4Lu7lk+dflguDJEpvV6OoguKv3LRD9opv9ek2ibQF8h1yNzehfPVpdJ
	 eNS1qUCwjozhA/Ubmf0glKdbi/xpwZxcseG41EmzlK2hJiDDTeRZ65sxd95m/HjWh5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MO+KhcN/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3579606A32D
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 03:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3579606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MO+KhcN/
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso561434a12.3
        for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 19:43:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796355828; cv=none;
        d=google.com; s=arc-20260327;
        b=T+O17b6PIOVXIfnPMGtwQg2gZCjAZ3Z1vrCSJmzvGL34eQPf8r9ld1h9+svx3h5NzP
         CZEP93QDTCmJcKrNwSRirooLx2NmyiYrHQNnqNGXTjYHEk9uiZqIHjiEGm9Y/Y/iNTAx
         FaGQK3kanrJyF5aSrEBMkBjeyYYIdkp0Yk2A/IPP/BUQknsDFIHj5sxRyS3EQA+V+IqI
         U0ppvk6syXO/VicMMPeszfobl1pna8/v/GfKV8y27cJwZXWbSt8fxorRtB43SjjYAtBc
         cBWlKMf6di3oGNWsa+yrAzMImPRuAs7/q0OdAICCLu6Zhs3jCAXn7Q1VcORl7ym0ufSe
         xveA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wXcQbiVaSnt2PO08DEpbA/S8Ap6n5J3LllAkkl9El18=;
        fh=Ie4Y0NmEhs5xtFRkSjDz8b+3SFLWlIPUUgca5oyWkEA=;
        b=m8vATMS53Bw1NWW+3Sv55WOb/2EoHs+l4+5/LUvGqKKWN6PiUveXx42R2j0HKRtefj
         IhGaFsEIszbHuTrmbGJvP1lw6suga7n+10NBdMoqG/9yOeRuzddQcj+bH9LxxtGWD3NH
         N4KFq7hIiw87BKiU46AaGbyBjVtJwK4OzlwkwG/wtrXM9qhBuYRrRcDUB7BfHwuQMt+Y
         inCFLm3RVW2dA2+reMS0QQg/ITb20SFOmRRuTKEYJr4x2+mxpDg8TqJge5LexZHVQ/AC
         /AvQbTy+KS9PmqXr7ia/f1y6Fon9+EUN0Q2pHZgHoii/d8Hfd2mGHs51aAJysm2n8f0U
         Htvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796355828; x=1796960628; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wXcQbiVaSnt2PO08DEpbA/S8Ap6n5J3LllAkkl9El18=;
        b=MO+KhcN/nHK2RtTi+8Bbfbo56cHBia2VDJO9ZACs+5VfRJzR0RLv8nnSnkSDSTi3KB
         oXH1TBRmCJXNnheS9XaI2bsHtMx0n72r7yuISIN2dLAOr0DNVcGaKx32Zd4YAYimtsmE
         Zr1OjFVX2aOCgYMHO2jnCRZPGbRlsed2PC/0JeUrLb7g1yxPsgpnNcgTvAZmeLvmV0R4
         OJJc3uscvIfZ726vD5hZyI4RnY/tjJPO8pRaVgvA6NQNQpQCZWlwQJ5cXnVPl2jWvjoZ
         vLisbNIb6zsBcXcC6u9h8aC5cDxID2Qs5JqpQRFpoMFSuvJjEJdUO3gaqkknFpswZOo1
         cv0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796355828; x=1796960628;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wXcQbiVaSnt2PO08DEpbA/S8Ap6n5J3LllAkkl9El18=;
        b=h3quPXcn1tYcdkqBig+iC3AQxJO7zs7k5BEKCiQI2PS0J4Uz4yptlySH3g3c1zAeOH
         /qJBhbExtwmX3QKpuoGnpBjnl7NHWJ/2PynifLG6GsebfhLP1YsWXHIcqN4kHNkRmi0i
         F8OFrQd8wIDjRWlZxLsiAiSmV1W6i4AV/g8dcv/dd33MKPj9XTKK7VEJbh0SpahATgyw
         S1stlSaaVVD9X9OrROfzgEboFTZ4W5b0Ff7rNnfdECrv4LQwmXjueXSbWJ4Hlet6huS9
         eHIjsOEwZ1sY9pwZk+Unb22jK8/X6DcvJjdYE9YJhSI8ulJrUV8KB8WKmTlJ9UYooF5u
         hTDg==
X-Gm-Message-State: APuU4Z8bz/XkOPdYHrmIewUNKErHI4/sxwafMXqkPENe7Osw9yN9mt+a
	MCUicKRR3RPsSU9C1FHP3xVOXkEeRvmHTLMIK4U8VAYQBM78IrIbd4K8GxLXgM7JOWYvHXh5uS3
	ngjInzjvK92fbKJEdBAwpfywdirkwywE=
X-Gm-Gg: AZFdTZct8I1mv1Ua9MXp0NdA1HbNkp+VNBUYIOqQvLWrm9QRpnHaWmr+mHha64QLhFH
	rDMcjlQ8blaksUJ6/fgfHqsTYtTz2B61VA3o6HOkEObdgLvVH0A2roacFeh5Vi9aL//oJAcVpJ4
	LsqT2bDJwOS2XXVYNCPq4WyNqCaD64U/q7YgzgNr5RYoRqSHTAjHkbRO6OwmJWuq56ZvNr9gBH5
	nxa7i92aw/0BRMlDxGryvvMu0ZRUofOQTj+h/w88gV1OXBUdGWBX0lXwIf9WSsP6PGseG9VBpZn
	EdAnViiZs3hUaFNnKrCSXpfycwFa7JmoPvdm3laMgc/qwjWYwMFoWEq6jnKWd3HLwTGZ6anuQsh
	1yRg1MvvLk3nAjcM0qwEJYNrMVYLOIm2Vq20=
X-Received: by 2002:a05:6402:1cc9:b0:6b8:823:9b4f with SMTP id
 4fb4d7f45d1cf-6bcc2258628mr416391a12.38.1796355827839; Thu, 03 Dec 2026
 19:43:47 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-kbug-l986-v1-1-00584b0bc42a@gmail.com>
 <sashiko-outbox-249015@kernel.org> <CABjBT5U5DUoT2UyZVT6SSxT4VAdSDna-RmnrAwf2kZZnQE86xg@mail.gmail.com>
In-Reply-To: <CABjBT5U5DUoT2UyZVT6SSxT4VAdSDna-RmnrAwf2kZZnQE86xg@mail.gmail.com>
From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Date: Fri, 4 Dec 2026 10:43:36 +0700
X-Gm-Features: Aa3M54qMph_F5dGdqRCwKwzb1rAZjSrDAbGfF7yJnr4NU6N0rUMLqVfg2f7KAVg
Message-ID: <CABjBT5XRusiYPLOPy28KVhBWdv_Y-km_dJZZ=9tPze5rGWmaYw@mail.gmail.com>
Subject: Re: [PATCH] scsi: target: configfs: Bound the output of target_dev_lba_map_show()
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 04 Dec 2026 03:02:23 +0000, sashiko-bot@kernel.org wrote:
> Can these scnprintf() calls still exceed configfs's 4096-byte attribute
> limit on kernels where PAGE_SIZE > 4096?

Yes. On arm64 with 64K pages, v1 still hits the WARN_ON_ONCE() in
fill_read_buffer() and the read returns -EIO, the same as without the
patch.

v2 limits the output to 4096 bytes:
https://lore.kernel.org/all/20261203-kbug-l986-v2-1-a30c20afbc2f@gmail.com/

Anh


V=C3=A0o Th=E1=BB=A9 6, 4 thg 12, 2026 va=CC=80o lu=CC=81c 10:40 Anh Nguyen=
 Hoang
<anhnh.4work@gmail.com> =C4=91=C3=A3 vi=E1=BA=BFt:
>
> On Fri, 04 Dec 2026 03:02:23 +0000, sashiko-bot@kernel.org wrote:
> > Can these scnprintf() calls still exceed configfs's 4096-byte attribute
> > limit on kernels where PAGE_SIZE > 4096?
>
> Yes. On arm64 with 64K pages, v1 still hits the WARN_ON_ONCE() in
> fill_read_buffer() and the read returns -EIO, the same as without the
> patch.
>
> v2 limits the output to 4096 bytes:
> https://lore.kernel.org/all/20261203-kbug-l986-v2-1-a30c20afbc2f@gmail.co=
m/
>
> Anh
>
> V=C3=A0o Th=E1=BB=A9 6, 4 thg 12, 2026 va=CC=80o lu=CC=81c 10:02 <sashiko=
-bot@kernel.org> =C4=91=C3=A3 vi=E1=BA=BFt:
>>
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Medium] scsi: target: target_dev_lba_map_show() exceeds 4KB configfs
>>   limit
>> --
>>
>> commit 3c3acef60382791667727ab0d330848e93b99d18
>> Author: Anh Nguyen Hoang <anhnh.4work@gmail.com>
>>
>> scsi: target: configfs: Bound the output of target_dev_lba_map_show()
>>
>> This commit replaces sprintf() with scnprintf() bounded by PAGE_SIZE - b=
l
>> in target_dev_lba_map_show() so formatting the LBA map cannot write past
>> the configfs page buffer.
>>
>> > diff --git a/drivers/target/target_core_configfs.c b/drivers/target/ta=
rget_core_configfs.c
>> > index 2b19a956007b7..bb35d2dc48add 100644
>> > --- a/drivers/target/target_core_configfs.c
>> > +++ b/drivers/target/target_core_configfs.c
>> > @@ -2601,12 +2601,12 @@ static ssize_t target_dev_lba_map_show(struct =
config_item *item, char *page)
>> >
>> >       spin_lock(&dev->t10_alua.lba_map_lock);
>> >       if (!list_empty(&dev->t10_alua.lba_map_list))
>> > -         bl +=3D sprintf(b + bl, "%u %u\n",
>> > -                       dev->t10_alua.lba_map_segment_size,
>> > -                       dev->t10_alua.lba_map_segment_multiplier);
>> > +             bl +=3D scnprintf(b + bl, PAGE_SIZE - bl, "%u %u\n",
>> > +                             dev->t10_alua.lba_map_segment_size,
>> > +                             dev->t10_alua.lba_map_segment_multiplier=
);
>> >       list_for_each_entry(map, &dev->t10_alua.lba_map_list, lba_map_li=
st) {
>> > -             bl +=3D sprintf(b + bl, "%llu %llu",
>> > -                           map->lba_map_first_lba, map->lba_map_last_=
lba);
>> > +             bl +=3D scnprintf(b + bl, PAGE_SIZE - bl, "%llu %llu",
>> > +                             map->lba_map_first_lba, map->lba_map_las=
t_lba);
>> >               list_for_each_entry(mem, &map->lba_map_mem_list,
>> >                                   lba_map_mem_list) {
>> >                       switch (mem->lba_map_mem_alua_state) {
>> > @@ -2626,10 +2626,10 @@ static ssize_t target_dev_lba_map_show(struct =
config_item *item, char *page)
>> >                               state =3D '.';
>> >                               break;
>> >                       }
>> > -                     bl +=3D sprintf(b + bl, " %d:%c",
>> > -                                   mem->lba_map_mem_alua_pg_id, state=
);
>> > +                     bl +=3D scnprintf(b + bl, PAGE_SIZE - bl, " %d:%=
c",
>> > +                                     mem->lba_map_mem_alua_pg_id, sta=
te);
>> >               }
>> > -             bl +=3D sprintf(b + bl, "\n");
>> > +             bl +=3D scnprintf(b + bl, PAGE_SIZE - bl, "\n");
>> >       }
>> >       spin_unlock(&dev->t10_alua.lba_map_lock);
>> >       return bl;
>>
>> [Severity: Medium]
>> Can these scnprintf() calls still exceed configfs's 4096-byte attribute
>> limit on kernels where PAGE_SIZE > 4096?
>>
>> In fs/configfs/file.c, fill_read_buffer() caps simple attributes at
>> SIMPLE_ATTR_SIZE (4096) regardless of PAGE_SIZE.  On architectures with
>> larger pages such as 16KB or 64KB, an expanding LBA map can still format
>> past 4096 bytes, triggering WARN_ON_ONCE() and returning -EIO.
>>
>> Bounding the output to min_t(size_t, PAGE_SIZE, 4096) (or exposing
>> SIMPLE_ATTR_SIZE) would avoid that on non-4KB-page kernels.
>>
>> --
>> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-kbug-l9=
86-v1-1-00584b0bc42a@gmail.com?part=3D1
