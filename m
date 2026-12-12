Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797078295;
	b=tsW5H2xHftt6jLe+kWjx9SwiJfMvkVHTMvSskEbJE7saUOuB9LoxCVRqAjRlmFzV4jza
	 DK9v9m8udzhM2yLEbmfY7YROI2a5bSSwQtGyO9WZzzVl1B2Q2V0N2WSTl/S0HoAbTOhXd
	 fr59+FykPiAkr8v6PLa/g4Hwb8VxAkQVHuJE5ea0vxeVMunziQL+gJNdz7PMJFa5YcgTe
	 TYHQk1cUGi4r8/yl8Hr+ExhNyCZyw167VdSER2Fh8UwKsKt74UyeyIfRJd37GcS8ghuGD
	 Gy0EwsILyCdMBUg2V5lTl/lb4IR77wMFKQ8s6+Asyx1S2eFjsyWZZB5go8GlX58oQ9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=e6V02RGIoG0ldnLhGiOtrQZLrmrAOvA7YC/7nRwiyPQ=;
	b=iZmzTjycPzCezVDhWWBv1HLeqvwL2b6VR9S0wyXqIYj0b7jIew5dUs96LS+ryUoiJcAH
	 +ttyq91lQJHyIDuf2rxalljLMjQJ1Y4Tqudxr9fdDmszogz3NoSLdSauXi9xfVWF7RQJD
	 y10E7pPq/zG3QId3Bfa8n4fz+Mhtm6r0u4Ciy0qzDFlYvGOhSXbnxdBM0H8PY6+7cm44x
	 hHOQGCIrjKj8CUYUaODRIdRUmuoKsr4bL0Qzz/GD2657HUj8xMDoqijmIbgJ6FNnQaQGV
	 t7oZzc1l416t9tDuAVDV/r5Fdck+WpstwPm0LjsxVtGBhtYW5nx+O0zvBgkXWaK+bMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NfDvh8qt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1EB606A327
	for <linux-scsi@vger.kernel.org>; Sat, 12 Dec 2026 12:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F1EB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NfDvh8qt
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94a7cf5badbso226749485a.1
        for <linux-scsi@vger.kernel.org>; Sat, 12 Dec 2026 04:24:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797078293; cv=none;
        d=google.com; s=arc-20260327;
        b=ksMDKE9bsynAeisB0ha3I4P84BNqwv5QfMikkGRXL006nCRf5un1fQEMx/UZyDwumA
         JTJ0OUYQxhC9Eu/2F/OId83CvSQfxxNPZbmZgNF/7XdqzVDIPcjFSe5nbuyni1Sb+KsW
         jptFd748kDNXMM529ocgGY9Zco+eZo1kb3ijxiR6W4YutC9st1bnBdzHmmrjdT8UvaLs
         cGnu1hDm02zsRGmH3DpARXLSprZg1L27AZe5zA4+8WU3UKAcZ/fjSEbUXbE/yFqnHzdd
         qJj2UdLQC5ddRfBuPPbQ5qcMum9+eW3I3CxcDkbmirW+JP5vqIkMbB/LefbI/30nnjhP
         48+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e6V02RGIoG0ldnLhGiOtrQZLrmrAOvA7YC/7nRwiyPQ=;
        fh=Ie4Y0NmEhs5xtFRkSjDz8b+3SFLWlIPUUgca5oyWkEA=;
        b=n2a8nW2FqSTsmzxyB/z/dYr0eL99KYIlbReMlXr+VqoCB/ofgJab7q7bjkVs9i1xZp
         LwOG+sW3WErKPOvEqedCsCKvShoxbCBHnprSiyNbG50TRMKnUd/prmq9ygmCUtmcwhKP
         Mhl+ndhR7BORs1qD/ofaSmwWO4XFynz733WtJZy/PhBz3XL4MOS39FN5+y4lOcXC1IzI
         XFmqo+rJ6DCIwo+TQ2G4j2l3AGNGLHwldAEObCN6NNovhDU58twryN5b6v/EYqnPHq1T
         b6V/mZ4A4HDxArtiX7JlxRMiARApI6nDXndnrCloTZYWbjYuKXv/IvwFW0PEkmYbT0my
         HQNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797078293; x=1797683093; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e6V02RGIoG0ldnLhGiOtrQZLrmrAOvA7YC/7nRwiyPQ=;
        b=NfDvh8qtxAf9DwKKaP/ypocT2wgJhCW+uU8TVvfjeVfKoyHIEzF/5/h+O6uVmk3hG1
         O3kM3S4Yl7uSlInt9uB8a6uW7Ti1Fn6Yu9KDsc5/7PD4Lcpt/jTp4QBfl9WECDEQXYzP
         tz8osCrsWKPnhsoA/TIwX86ujOy4vAlXtV3g567SMNbSGgEofjD3PFBvL6LA4VTbM4q5
         XNtVU4TW7wanxC+cNsysbP0sqKnwXWwE3uBnwMxmyScAI6gfCrbeaNi2bBW7TXa5usLo
         SteZmX2VfYNic+4oFYDdD0amiHXqWtV8IwCIhOv74ACJ3TqO7EBCq2VDDO0oWKquu/YE
         fPGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797078293; x=1797683093;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e6V02RGIoG0ldnLhGiOtrQZLrmrAOvA7YC/7nRwiyPQ=;
        b=ZKupLzM5/aMixEAf+OUMnuPAdrbZCYVlW+hiXt0TbIJMtqkP7le9NsqGYuKImwZb54
         pJpmbmnhjK24eysFQQJK682IjVXSObVQ+w+uNAnm7eetJtaGsswEs68ItnvVx4+aIw00
         s0oE+pbcbA/uWUYn4GRof/HG9BeNrrRwsmwpm6A5TekB/0efnwWb3cnM7eJLpn5sxC9G
         uDQH7C0d9/zv2sLCwF45TTOojtESrUghKuDQog5bzv2N0FdIJAWy+u9AZeza/y0z7eI5
         VGQATgxM7M18mKcTmuRCREOjA5KQCFa5u2wnPlYBuhWjXwaGLVF8cx4M0nl/FJK6KXKM
         EK0Q==
X-Gm-Message-State: APuU4Z9e57YhCwrkW7ISOK7Ejl3CtGCnRov/wI1c36JfRyakirUh6C8W
	oPiS4l6BnFGPTnRx/m8FzuhHZezCzIRtOAjgpZUlVk1F6PXa4vZG15N6aVMbMow88kB5iBV7Mo0
	DmufL1BfxfGYaXMmc0TRE8uD2s0Sy87U=
X-Gm-Gg: AZFdTZfrMWYnGyQOsquV8e08VO0sSMj9Mu03dQ59O56BOUYojQdVbliAoaCUid/YnQN
	GUCWIpb/VXOWeGBYbtoAz4JolEodFZPVNVC74lvJegp84TDs/ZKonYsX5iCtPRYIghvEIiN7erx
	oJKgnYVU8JEFmtSCF+AqkZjDtl3gBTprGFpQhSU5C4W9Vb3jMNUpxM7FSJ53okqi9mtFxL9UtTP
	wVFlX2wbb/5WO/reZqfR2GCs1iiwBhOOlF4FBRWK/7eVrIxPnbmFJvAoITdNIL5/Cd2dC9pPFbq
	FEk5ZgWRfevVywg4gMpr3yLqgUa6QR79PD4ugND7O2xPd8n4ywtOK7K9FimlWRHBJAQCG4bP87V
	+Knk7/Mcv1eeEwwqK7SNFZDtO/XU1AFtJ4ZNSjtFYhySmlHhyZ6dRee9puA==
X-Received: by 2002:a05:620a:2995:b0:94a:cd45:78ee with SMTP id
 af79cd13be357-94af8793786mr319944085a.21.1797078292650; Sat, 12 Dec 2026
 04:24:52 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212103153.13627-1-physicalmtea@gmail.com> <sashiko-outbox-265441@kernel.org>
In-Reply-To: <sashiko-outbox-265441@kernel.org>
From: Jia Jia <physicalmtea@gmail.com>
Date: Sat, 12 Dec 2026 20:24:16 +0800
X-Gm-Features: Aa3M54pylKja8qu1VNeLAKWFKm7Km2Blnfstct-gdfceHU1Ni_mE9gJ0Ee4zYyM
Message-ID: <CAJwVaM+vW=sTLY3+9K9RF=Vuw_jiruZ8z7trhsBAjDGb2Ctp+A@mail.gmail.com>
Subject: Re: [PATCH] scsi: target: sbc: reject protected WRITE SAME before DIF processing
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] scsi: target: sbc: sbc_setup_write_same() leaves
>   cmd->data_length mutated
> --
>
> commit 159903d83ad8a54ad365e5e1888bc73601dace7f
> Author: Jia Jia <physicalmtea@gmail.com>
>
> scsi: target: sbc: reject protected WRITE SAME before DIF processing
>
> This commit rejects WRITE SAME commands with a non-zero cmd->prot_op in
> sbc_setup_write_same() before DIF processing or backend execution.
>
> > diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_c=
ore_sbc.c
> > index d50be66d32b95..e8b4c17a7994f 100644
> > --- a/drivers/target/target_core_sbc.c
> > +++ b/drivers/target/target_core_sbc.c
> > @@ -342,6 +342,11 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned =
char flags,
> >       if (ret)
> >               return ret;
> >
> > +     if (cmd->prot_op) {
> > +             pr_err_ratelimited("WRITE_SAME: Protection information no=
t supported\n");
> > +             return TCM_LOGICAL_UNIT_COMMUNICATION_FAILURE;
> > +     }
>
> [Severity: Medium]
> Does this error path leave cmd->data_length mutated by sbc_check_prot()?
>
> When WRPROTECT is set, sbc_check_prot() overwrites cmd->data_length with
> sectors * block_size before this check runs.  On TCP iSCSI with Immediate
> Data, iscsit_process_scsi_cmd() now sees cmd->sense_reason set and tells
> iscsit_get_immediate_data() to drain up to cmd->se_cmd.data_length bytes.
>
> For a single-block WRITE SAME carrying 520 bytes (512 data plus 8 PI),
> cmd->data_length shrinks to 512, leaving 8 unread bytes in the TCP stream
> and desynchronizing PDU framing.
>
> In addition, iscsit_handle_scsi_cmd() still calls iscsit_allocate_iovecs(=
)
> after the CDB parse failure, so an inflated cmd->data_length from a large
> sector count drives an oversized contiguous kmalloc.
>
> Restoring cmd->data_length and clearing the mutated protection fields
> before returning, or checking protection support without mutating cmd,
> would avoid both regressions.
>

Thanks for pointing this out; I'll fix it as suggested and send a v2

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212103153.13=
627-1-physicalmtea@gmail.com?part=3D1
