Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441382;
	b=ShdDt3G+onmXc0pUO77jg/r8TptyezPLLMiWvdkiriBGQ3gYuJNomc7c6C6RGzqjdsol
	 85+PY2g+CD1WfkCEOL7gqGL/7gWEyPrLpnGByQeaFMl+bUkxPemSZ8k11sSwmAZHDci07
	 ymthNnEf5t14ADtMm2sPW3QR/yuzC7HshozxyEmrU+1k71Rus9+BjBv7xZlhkKfy0LKfr
	 NbnUZezNZj/EzPu9ibr+bsAzTJmPhOmDYMB5fpJC4giD4JPTc/s0pgKxLwPwEWqOq4MOt
	 OufKW8NmxscD2eOJ08nWswctE062afXA/KKzp6uU2WJnxMEqnQ6VBEzb6txVQXaYSNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441382;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=Gie5a8v79RvL9vtvmsaZHSsF+J54sUUY2kr6Ddg+7zM=;
	b=0s0n0USHOif0mJUbDEsq+ZURrnFWzdCw3ehYxTEyrRlUbXolOto1qtVZ6hSci+eEyY/k
	 dovjhqlOGR8hvnnbYZ7WzGrZCIeBKMdrsSziYXENDVasrJ2GmNbj7epsteKzr0UnDeIBc
	 y0hGQuCydaA+coL49N2r6WCO+PgeWx2MvvkjGf21UYSWVmKwcjjr+OZXMp/c4v3RDl5w1
	 Pj3FG4HdLv8pryy5y7ju+KCAJfOTnnHcZ2P5idOzxV5+j0rSdT5iL34DOj0t3klY4jSW1
	 kVVyR7H5PyLZlnu2NkfFw5adDBPEZQ8vtsMYLhrvzm4feQrq/Ei4MtWbpi01nVP7xWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HatTFaIP;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rbcrWbaC;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6D2606A31D
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B6D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HatTFaIP;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rbcrWbaC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797441366;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Gie5a8v79RvL9vtvmsaZHSsF+J54sUUY2kr6Ddg+7zM=;
	b=HatTFaIPeWH7vy2z8q84OTh5pnEpSEXNbNkkd8AIYwhN7d6oDX0UeJ5AAKgrVCBpXBFZWV
	8nJdYxBrJ0qA7HL8tOVxrFXl2zaMASyyXV6IF1OA6KQ1tKqMTmPdXtE9ObVwbot/nwFwT5
	gaOPO+xS39psrMErx8+7/SOmWw06xog=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-122-8Evd9zCRPJ-EFJeEURSS4A-1; Wed, 16 Dec 2026 17:15:51 +0000
X-MC-Unique: 8Evd9zCRPJ-EFJeEURSS4A-1
X-Mimecast-MFC-AGG-ID: 8Evd9zCRPJ-EFJeEURSS4A_1797441346
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-947a607ec40so239618585a.3
        for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 09:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797441346; x=1798046146; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Gie5a8v79RvL9vtvmsaZHSsF+J54sUUY2kr6Ddg+7zM=;
        b=rbcrWbaCvZ4soAX5hCL489dNBbmtYuqq8eIsmFaL0w9gwfLrKhrXcqDSCx1rDn8OUI
         Sh5hM9ZJD/aqbHoEHR6a7W1MTCiJkN1tMKjhyy2cwX8H8F8ZZmwZDscdiOngh2iIW6Nk
         daf3wmGRVBwMz3tJEFLno6YhZo+UtWENnEf+iNsGGpLQfkC6vVjQu0D14CaVBasBpEZ4
         lBAZDQEojqP7qV0JMcfyRZoonL+vrDttQSZHr5WvcrmQwVWjcCkdQRbjyhQN2FSX87z/
         sAwFP833LqKqc1+NRGbK4NtHJEJ3Zd46D3+EarcA5rrqrxD59223qYpGspCrQ3hptIk8
         cZow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441346; x=1798046146;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gie5a8v79RvL9vtvmsaZHSsF+J54sUUY2kr6Ddg+7zM=;
        b=DnrFtQKsHdzAmxxjJYFcy7Qnj7CKEMmr/zRnAKAjr3FNNKSzYZBFKscbvugbb5sJ6T
         Rz2NmChqZDPPImuVyJ4h71s+5N0gafAWolzzFLOnOfBc7F7fcr1TOLfVCvOG0ot66W9F
         I1KiT2JYmWQH2X8wrgxUXr/AJNxelG6+3xh01fmQxC2pdGXRhIXewqLqwEI7WA9G4pIJ
         HJr4822BqRauCbrXaGnqSfowqMKp2vEuPGbbp9e3BCzYpVZox92TrzcyFshfb7VLcmzf
         kN279jy+7WrVWyUG7Zdcoc69+z/PtG2dcZPBHOD8J3uRZ5eNgd1l19YriFH8GYMrTOwr
         in+g==
X-Forwarded-Encrypted: i=1; AL+hErER+GlFBArxmIy5jo448RssaDV2geu0wGd4Tsgv9x2Ld+X9VUCTZh1yQM2VHz9p3xZjtBnC094SD3U8@vger.kernel.org
X-Gm-Message-State: AB4q+uFYTar1Whe2Zjb/Tadd40lCBzax1WCIn5th/QAivGj1og2OXh4L
	4zCkVYo9RqeQcDKYhvnKd2Loa7HpS1tDr6celZPkvDGHgQ4RZL2DMD9wlNaO7CVi3vU0KN7tHSF
	02y5NES2YyBhVtefRxunAq8xj8snVwShOszAK2ooUJuhFOagJyYMsXN2V7znyJel/Z1ht80s=
X-Gm-Gg: AZFdTZfe0sSXMiWGzt8x/D7aK//AwwDaOtOHzH82lcrFMej/zNBF2KKh5RX0+6b1hLW
	LVlK/PHggBiA2ZpAOmsn5elV7E6eHQcmGhJsYn0CXluis0X5GF7z82Gl7t2k142/IHqy/KsLrzU
	dyNxD9vPM9qIusVtIgxAjLyYRd4NbSDs5MMuXde49XcFRII5HxKhRdRjpakWM2Q2Ax1dUMnoxEN
	auHl6pY/OPQwGqYXjeb5pYmncDjDMa+lpmPPz/ETWaQOiaTUhnp+c+n9goWc5rui6N9xOltnQm7
	1a0QCklu5kKVo+xcf7ssS7zYdAQKK12XhgavnrNerj0tFyAWIFdnfoI66Ch/zeuvzWEwpE4+Nyx
	CYGm+ZTZ9RyU7EeQNbxq3yrUzrVfcL4zZl36On9mZm0fH4eS/avLt064pRBvPI8uu6bVra5vB4M
	A/VLr75WZwVNxXDLEcLpdRK/MsNKW/CC3DhjMyPSMRuhAr/FGER5y55cpc/qFkpfdc/Perijdwd
	vIItfjZOw==
X-Received: by 2002:a05:620a:31a6:b0:94a:b3de:28b7 with SMTP id af79cd13be357-94d807173dbmr586185985a.53.1797441345650;
        Wed, 16 Dec 2026 09:15:45 -0800 (PST)
X-Received: by 2002:a05:620a:31a6:b0:94a:b3de:28b7 with SMTP id af79cd13be357-94d807173dbmr586176185a.53.1797441345067;
        Wed, 16 Dec 2026 09:15:45 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3eb77cc8sm220081185a.27.2026.12.16.09.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:15:44 -0800 (PST)
Message-ID: <70dbe66e8a2ccee42853099e414aa8072636b47a.camel@redhat.com>
Subject: Re: [PATCH v2] scsi: scsi_debug: Reject FORMAT MEDIUM on non-tape
 devices
From: Laurence Oberman <loberman@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>, Zhao Gongyi
 <zhaogongyi@bytedance.com>, 	mkp@kernel.org
Cc: James.Bottomley@HansenPartnership.com, Kai.Makisara@kolumbus.fi, 
	linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Date: Wed, 16 Dec 2026 12:15:43 -0500
In-Reply-To: <58f87014-321d-4f3c-b611-20f8e4355165@acm.org>
References: <20261216035824.85032-1-zhaogongyi@bytedance.com>
	 <58f87014-321d-4f3c-b611-20f8e4355165@acm.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-16 at 08:33 -0800, Bart Van Assche wrote:
> On 12/16/26 11:58 AM, Zhao Gongyi wrote:
> =C2=A0> diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.=
c
> =C2=A0> index c5c4312e23aac..fa2dbbd48dfbe 100644
> =C2=A0> --- a/drivers/scsi/scsi_debug.c
> =C2=A0> +++ b/drivers/scsi/scsi_debug.c
> =C2=A0> @@ -3719,6 +3719,10 @@ static int resp_format_medium(struct
> scsi_cmnd=20
> *scp,
> =C2=A0>=C2=A0=C2=A0	int res =3D 0;
> =C2=A0>=C2=A0=C2=A0	unsigned char *cmd =3D scp->cmnd;
> =C2=A0>
> =C2=A0> +	if (scp->device->type !=3D TYPE_TAPE) {
> =C2=A0> +		mk_sense_invalid_opcode(scp);
> =C2=A0> +		return check_condition_result;
> =C2=A0> +	}
> =C2=A0>=C2=A0=C2=A0	if (cmd[2] > 2) {
> =C2=A0>=C2=A0=C2=A0		mk_sense_invalid_fld(scp, SDEB_IN_DATA, 2, -1);
> =C2=A0>=C2=A0=C2=A0		return check_condition_result;
>=20
> Limiting this check to resp_format_medium() leaves the root cause in
> scsi_debug_queuecommand() unfixed: when oip->num_attached =3D=3D 0,
> scsi_debug_queuecommand() still skips checking (devsel & oip-
> >devsel).
>=20
> As a result, the other DS_SSC leaf entries in opcode_info_arr[] are
> still dispatched on non-tape devices (where devip->tape_blocks[0] is
> NULL and devip->tape_eop[0] is 0), and three of them still hit NULL
> pointer dereferences:
>=20
> - WRITE FILEMARKS(6) (0x10) in resp_write_filemarks(): tape_eop[0] -
> 1
> =C2=A0=C2=A0 underflows to UINT_MAX, so (devip->tape_blocks[partition] + =
pos)-
> >fl_size
> =C2=A0=C2=A0 dereferences NULL (both when count > 0 and when count =3D=3D=
 0).
> - SPACE(6) (0x11) in resp_space(): blp =3D devip-
> >tape_blocks[partition] + pos
> =C2=A0=C2=A0 is NULL and blp->fl_size is dereferenced for code 0 (count >=
 0),
> =C2=A0=C2=A0 code 1 (count > 0), and code 3 (EOD).
> - ERASE(6) (0x19) in resp_erase(): blp =3D devip-
> >tape_blocks[partition] + pos
> =C2=A0=C2=A0 is NULL and blp->fl_size =3D TAPE_BLOCK_EOD_FLAG dereference=
s NULL.
>=20
> In addition, READ BLOCK LIMITS(6) (0x05), LOCATE(10) (0x2b), and
> REWIND (0x01) are still accepted on non-tape devices, and DS_NO_SSC
> leaf
> commands (e.g. READ CAPACITY(10), UNMAP, COMPARE AND WRITE, ATOMIC
> WRITE(16), and WRITE SCATTERED(16)) are still accepted on tapes, even
> though resp_rsup_opcodes() already filters leaf entries via oip-
> >devsel.
>=20
> Your v1 patch hit a LOG SENSE failure on tape drives only because
> SDEB_I_LOG_SENSE (0x4d) in opcode_info_arr[] was given DS_NO_SSC by
> commit eaa326f5a8e8 ("scsi: scsi_debug: Enable different command
> definitions for different device types"), even though LOG SENSE is
> also
> valid for tape devices (which currently causes REPORT SUPPORTED
> OPERATION CODES to omit 0x4d on tapes as well).
>=20
> For v3, could you please:
> 1. Restore the (devsel & oip->devsel) =3D=3D 0 check for leaf entries in
> =C2=A0=C2=A0=C2=A0 scsi_debug_queuecommand().
> 2. Change SDEB_I_LOG_SENSE in opcode_info_arr[] from DS_NO_SSC to
> DS_ALL
> =C2=A0=C2=A0=C2=A0 (and check whether SDEB_I_WRITE_BUFFER should also be =
DS_ALL).
> 3. Point the Fixes tag to commit eaa326f5a8e8 ("scsi: scsi_debug:
> =C2=A0=C2=A0=C2=A0 Enable different command definitions for different dev=
ice
> types").
>=20
> Thanks,
>=20
> Bart.

Hello

Agree with Bart that this belongs in scsi_debug_queuecommand() and not
in the individual resp_* handlers.

On WRITE BUFFER, yes, from the tape side it should be DS_ALL. It is an
SPC command and is how tape drive firmware is downloaded.
resp_write_buffer() only sets unit attentions, so there is nothing
disk specific in it. It works on an emulated tape today only because
the leaf check is missing, so restoring the check without changing the
mask would regress it.

I looked at the other DS_NO_SSC leaf entries, and LOG SENSE and
WRITE BUFFER are the only two I see that need to change for tape.

Please copy me on v3 and I will test it with ptype=3D1.

Regards
Laurence
