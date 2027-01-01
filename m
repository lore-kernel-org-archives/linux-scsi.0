Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798767748;
	b=mAMOb84g8BufcDir3jkSQB8JMB4k30gNpC31Fbc8KpLn5N8fAeYbRWv9f3SyVT0oPAK+
	 tn2dM7GXwuwyDxmJeysMkKUQCijQimMvwn/lZK08DG7q/skx/mbCmvPZefK3egWqKwy5Q
	 ga4RH2XrwusonxvhnYzqaDOYM9tmbw1CdhlvJ+DvqOINKZLfW6+cQam5N648dRHUGbbyb
	 O4tZkXIGBW/jgxhDySqGC1aJwr8aunuenn/63RndNjB2g0GgenCEktgckYEvdzjs1cY8H
	 ryIwL7DxRs164speZdEyyQNpZIHVTmXnoeqx4A08vpSQYaMckflolIlvK1nC8QxlyMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798767748;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=jlyeGa9A261sivnn29LKiXy9nYIJZPExiyVmHihXXDc=;
	b=k5d3S/EQ7enviDJvuGq3txS35utsw4+BExtZsJw4oAOQ7pv0h2yJaML8IP8fvjXZJ2SA
	 bsFarcCqEsFTo4g8F6bDu6PR2jcTK0xv1dkZBe/Q3QEi3DRrOrf0JaTy740xMyJb5q34M
	 oI5KMkJps2kb1mcjDLV/eVPWk/yni/niTesHicBWJrgC4cLPzLHD5f68la+jv3gVVeSB/
	 jdNhohUPGUvjCs6lzcP9jogP/2SklcBuhqDBmRQ3+hjZHUGM5cV6wEt8rUChq0WUCnbQr
	 DtifyrsSh7BRCjo4vPwfVeypLwwxUHB26/tDeP4jrD/dtDSCGcS2vM73fF1ROhhJ1AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Gq3AOvn9;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NXL1J7eL;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2905C606A31F
	for <linux-scsi@vger.kernel.org>; Fri,  1 Jan 2027 01:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2905C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Gq3AOvn9;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NXL1J7eL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798767747;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jlyeGa9A261sivnn29LKiXy9nYIJZPExiyVmHihXXDc=;
	b=Gq3AOvn9gPGux7MlPpn6rRHmL+gQm26SWW3SzAwr5HIjuaCMUIhNqcmXahiSMz4xOQM1Zz
	ZD0wn6bB328eumYxC32iKMBRUfxu2DT/ljpFdDQZ/pP6aiUpDS//hw7L+atbXqiD/bSOXQ
	vGXmxed+J3c7mzKjd6z5Fw4yQ6rKtwU=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-595-8cXNPjhmM0uYkjwLDPIX7A-1; Fri, 1 Jan 2027 01:42:25 +0000
X-MC-Unique: 8cXNPjhmM0uYkjwLDPIX7A-1
X-Mimecast-MFC-AGG-ID: 8cXNPjhmM0uYkjwLDPIX7A_1798767745
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-926510958b2so135091646d6.0
        for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 17:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798767745; x=1799372545; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jlyeGa9A261sivnn29LKiXy9nYIJZPExiyVmHihXXDc=;
        b=NXL1J7eLbtOOqmsy4dnSxKkJIbDvGIrYKi0cB7nkMoBiUuekcZ9uDzv1ZWtX+JfXLg
         RlZo0sebsl5LJWe6UYAwigTWuswtEuZoHT2SFjne560e+iy9nJmo4LM1CsJaMUGmC1EE
         gZkhPtuKzvi06p8pZAIhkm3lKde1IUC51hRbhzimmFPsFxNp4tboXxj2vt6ixTXgJIRz
         6v7/gTGCkMVlI584T17I7v7sIG6FFL+0tl77merxZqmEtnIQUOJUzY4a5WnqTPutsxvt
         JL5GuTPtBCise/UedZmu3OhvF/7EUPFSPbUAyQ4hXgQ/TMUa97emYnLjWMAeC963B+UC
         4GuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798767745; x=1799372545;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jlyeGa9A261sivnn29LKiXy9nYIJZPExiyVmHihXXDc=;
        b=ySg+/qze8V81m14wWMSp4OaG8Ft10RDV+TbdqaVEduWBGznv+xrns/Ftk9xcGDZJGj
         +xqSF6ikQ3E5a6NGM0Zg/AUsZMqJmUaI6j1RTD5a6HWqs2T5+oApcn8uuXNPsrwY2SRJ
         7iSJuVAbcaPFMCMdGCacAymhFq7TdL7cQQlCe9lN1W+fNvKBIm2IdgVPck8zvIigXip7
         WIJDyoV4Cm1asjhBvlsOt8XLmGJRwaqNqTHosSCMJVKhf5nNPlPl7fh/T+1mAMVmPZWi
         HmP26amor5+Fhb/TtV567qXwQNp0cS/DN4fBlCMztqaulcOAgf8snxmfx3vo0HMwIEsf
         Tuvw==
X-Gm-Message-State: AB4q+uFMxtisLZpHBs/1oBEGZwqNFjuSX+5P8M6WA2AY60FwIOJ/DEal
	OcZCLA9zVgw8zr147qRhPMZ7mK2telk+4Wn2cLLNEvfViUyrL1BzSgGaVVyHBeQoWy4DWjEPDk5
	7KH3WruGeYaskCqNPuucLJHc+1nbdLiZ663jnB9JM4u9u58AhXM/NuMCQkU9HBPc=
X-Gm-Gg: AZFdTZeGdDO2kdWftuJQPIIABQ+U/ELDxcymxf76ZhIuMRXWDIb/JfzOxziFV2yqQAs
	3zdMQ+xs5e4bUy5AflM5SHC7A+OwwfMr312wly9+se3NoW5Bdvh1KPlgbN/N0iWqWaQq/6y+ujw
	BT4SoZAcZiYNNnlGACeL2EZfc9pRdplhFI+gQVlctrxhiZcC0fJSWpNEGCclbNQBcb+78RuwqKJ
	hDPOx1W1o8WrMvVP93k6NVaKBzFmt5xPQ6Bc/ddhZXpquOGvzcRE2qMtWaOBBJFHQgZMovNuFlY
	27eG5S2oNSTOlclqSoSXyL5PSSLFxLxHT9A4d3z9R+pNnMCo51U2+7Qc3zk/CvaqiJ0cNzKK6FK
	osmgjpliAAp/EGrUO3xiDIPpFWQ4/DPgnJlxdVV1oJn4aEcIrOdM9BA31Ok78NC7UEa46vkodet
	4PQQuq+VRtjxBoMauFArSlhpjRgvJbfTRm35KzOExOJ0dFjtWL99ESWKqClL3GR4YLOpm83Tqva
	WniRWvw3ma4BFRHfajDr3CvyOCdTsz2jycNaXsBNpkrnKpWm3qKG6zO2sg=
X-Received: by 2002:a05:6214:224d:b0:923:e168:5e46 with SMTP id 6a1803df08f44-9249fd368ffmr581741716d6.12.1798767744712;
        Thu, 31 Dec 2026 17:42:24 -0800 (PST)
X-Received: by 2002:a05:6214:224d:b0:923:e168:5e46 with SMTP id 6a1803df08f44-9249fd368ffmr581741426d6.12.1798767744204;
        Thu, 31 Dec 2026 17:42:24 -0800 (PST)
Received: from loberman-thinkpadp1gen5.rmtusma.csb ([47.14.99.77])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc58a6sm317921926d6.5.2026.12.31.17.42.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:42:23 -0800 (PST)
Message-ID: <7c4cda611c0935f1e007745fa644f2defae785ee.camel@redhat.com>
Subject: Re: [PATCH v3] scsi: st: validate EOM sense residual against
 transfer blocks
From: Laurence Oberman <loberman@redhat.com>
To: Junlin Li <junlin_0118@163.com>, jmeneghi@redhat.com, 
	James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Date: Thu, 31 Dec 2026 20:42:21 -0500
In-Reply-To: <f11c6c863a15207a80efd60a5685ec46ea4aafbe.camel@redhat.com>
References: <20261231093134.2932018-1-junlin_0118@163.com>
	 <f11c6c863a15207a80efd60a5685ec46ea4aafbe.camel@redhat.com>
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

On Thu, 2026-12-31 at 10:02 -0500, Laurence Oberman wrote:
> On Thu, 2026-12-31 at 17:31 +0800, Junlin Li wrote:
> > In st_write(), when WRITE(6) returns SENSE_EOM with remainder_valid
> > set, cmdstatp->uremainder64 is cast to int and multiplied by
> > STp->block_size without checking it against blks.
> >=20
> > In variable-block mode (STp->block_size =3D=3D 0), blks =3D=3D transfer=
 =3D=3D
> > do_count. A buggy or malicious target returning uremainder64 > blks
> > makes undone exceed do_count and enter the fixed-block EOT retry
> > branch. That branch passes negative (transfer - undone) to
> > move_buffer_data() (OOB memmove()) and divides by STp->block_size
> > =3D=3D
> > 0.
> > In fixed-block mode, large residuals can overflow int or byte
> > counts.
> >=20
> > Check uremainder64 > blks inside the SENSE_EOM block and route
> > out-of-range residuals straight to the ST_EOM_ERROR / -EIO lost-
> > data
> > path. Also restore count with count +=3D do_count instead of
> > subtracting
> > do_count a second time in the ST_EOM_ERROR branch, matching the
> > non-
> > EOM
> > error path. Subtracting twice underflows size_t count on single-
> > chunk
> > writes and overwrites -EIO with positive (total - count) on multi-
> > chunk
> > writes.
> >=20
> > Found by LLM-assisted static analysis.
> > Compile-tested with W=3D1 on x86_64; not tested on real tape
> > hardware.
> >=20
> > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Junlin Li <junlin_0118@163.com>
> > ---
> > v2 -> v3:
> > - Restore count with count +=3D do_count instead of subtracting
> > do_count
> > =C2=A0 a second time in the ST_EOM_ERROR branch, matching the non-EOM
> > error
> > =C2=A0 path (reported by Sashiko AI review).
> >=20
> > v1 -> v2:
> > - Move the uremainder64 > blks check inside the SENSE_EOM block and
> > route
> > =C2=A0 out-of-range residuals to the ST_EOM_ERROR / -EIO path instead o=
f
> > =C2=A0 skipping SENSE_EOM handling (reported by Sashiko AI review).
> >=20
> > v2:
> > https://lore.kernel.org/r/20261231091004.2926086-1-junlin_0118@163.com
> > v1:
> > https://lore.kernel.org/r/20261230140348.2653192-1-junlin_0118@163.com
> > =C2=A0drivers/scsi/st.c | 13 ++++++++-----
> > =C2=A01 file changed, 8 insertions(+), 5 deletions(-)
> >=20
> > diff --git a/drivers/scsi/st.c b/drivers/scsi/st.c
> > index e9d41e3cc2dd..441230b1c2ef 100644
> > --- a/drivers/scsi/st.c
> > +++ b/drivers/scsi/st.c
> > @@ -1827,16 +1827,19 @@ st_write(struct file *filp, const char
> > __user
> > *buf, size_t count, loff_t * ppos)
> > =C2=A0			DEBC_printk(STp, "Error on write:\n");
> > =C2=A0			if (cmdstatp->have_sense && (cmdstatp-
> > >flags
> > & SENSE_EOM)) {
> > =C2=A0				scode =3D cmdstatp-
> > > sense_hdr.sense_key;
> > -				if (cmdstatp->remainder_valid)
> > +				if (cmdstatp->remainder_valid &&
> > +				=C2=A0=C2=A0=C2=A0 cmdstatp->uremainder64 > blks)
> > +					undone =3D -1;
> > +				else if (cmdstatp-
> > >remainder_valid)
> > =C2=A0					undone =3D (int)cmdstatp-
> > > uremainder64;
> > =C2=A0				else if (STp->block_size =3D=3D 0 &&
> > =C2=A0					 scode =3D=3D VOLUME_OVERFLOW)
> > =C2=A0					undone =3D transfer;
> > =C2=A0				else
> > =C2=A0					undone =3D 0;
> > -				if (STp->block_size !=3D 0)
> > +				if (undone >=3D 0 && STp->block_size
> > !=3D 0)
> > =C2=A0					undone *=3D STp->block_size;
> > -				if (undone <=3D do_count) {
> > +				if (undone >=3D 0 && undone <=3D
> > do_count) {
> > =C2=A0					/* Only data from this
> > write
> > is not written */
> > =C2=A0					count +=3D undone;
> > =C2=A0					b_point -=3D undone;
> > @@ -1857,7 +1860,7 @@ st_write(struct file *filp, const char __user
> > *buf, size_t count, loff_t * ppos)
> > =C2=A0				} else {
> > =C2=A0					/* EOT within data
> > buffered
> > earlier (possible only
> > =C2=A0					=C2=A0=C2=A0 in fixed block mode
> > without direct i/o) */
> > -					if (!retry_eot &&
> > !cmdstatp-
> > > deferred &&
> > +					if (undone >=3D 0 &&
> > !retry_eot && !cmdstatp->deferred &&
> > =C2=A0					=C2=A0=C2=A0=C2=A0 (scode =3D=3D NO_SENSE ||
> > scode =3D=3D RECOVERED_ERROR)) {
> > =C2=A0						move_buffer_data(S
> > Tp
> > ->buffer, transfer - undone);
> > =C2=A0						retry_eot =3D 1;
> > @@ -1875,7 +1878,7 @@ st_write(struct file *filp, const char __user
> > *buf, size_t count, loff_t * ppos)
> > =C2=A0					else {
> > =C2=A0						/* Either error
> > within data buffered by driver or
> > =C2=A0						=C2=A0=C2=A0 failed retry */
> > -						count -=3D do_count;
> > +						count +=3D do_count;
> > =C2=A0						blks =3D do_count =3D
> > 0;
> > =C2=A0						STps->eof =3D
> > ST_EOM_ERROR;
> > =C2=A0						STps->drv_block =3D
> > (-
> > 1); /* Too cautious? */
> >=20
> > base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
>=20
>=20
> Hi Junlin,
>=20
> Thanks for the patch. Unlike the earlier EOM cleanup, this fixes a
> real
> problem.
>=20
> Initial testing of v3 looks good. Using scsi_debug on 7.4 in fixed
> block mode, with a volume overflow inside previously buffered data, I
> can reproduce the count problem. Without the patch, a 48K write
> returns
> 16384 although none of that write reached the tape. With v3 it
> returns
> -EIO as it should.
>=20
> The check of the residual against blks looks correct from review, but
> I
> have not exercised it in testing.
>=20
> I want to finish regression testing on a real LTO-5 drive, including
> writing to the real end of tape, before I Ack this. No need for a new
> version in the meantime.
>=20
> I had AI assistance (Claude) with the review and the test script.
>=20
> Regards,
> Laurence
>=20
>=20
Hi Junlin,

I have finished testing v3 on 7.4 and it looks good.

- scsi_debug, fixed block mode, volume overflow inside previously
  buffered data: without the patch a 48K write returns 16384 although
  none of it reached the tape. With v3 it returns -EIO.
- Our tape test suite on scsi_debug, with and without direct I/O: same
  results with and without the patch.
- The same suite on an HP LTO-5 drive with v3: no failures.
- Writing to the real end of tape on the LTO-5 (1.5 TB, variable block
  mode): early warning is reported as -ENOSPC, and all the data st
  accepted reads back correctly.

The check for a residual larger than the transfer is reviewed only, as
I have no target that returns one.

Tested-by: Laurence Oberman <loberman@redhat.com>
Acked-by: Laurence Oberman <loberman@redhat.com>

Regards,
Laurence
