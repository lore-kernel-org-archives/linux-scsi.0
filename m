Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797783962;
	b=mAcK8rL/4x+v4aq5PnO0F7d1fkkAniNeYb7ACiaHOlVIKvZlGgWPTm55+a+3R1sUIsib
	 jJT5n6ntMhBjRCsdJWQPxAiT0FUL1nr6mjCmm78xxqi+G5Aw3mB6EEYXLjLwrDYtT3tO/
	 jYEcyRNUKZ+skTauIhtgdExW8Ae7NQgZZpyF2UbrzhVOxPPZwf9gBv6muiix5Zmnxn94X
	 VChTKZmIWD3U/rhRZR3X08ZXYiXMWC75oFF4bmn4GTSW3sQ0YEeQv+4hJnDmkFvmRhouv
	 2Yc5QK9RMcfk4I0vIzViDTBsV2avQhaR5PjLqjjgwNxnJHoV7jqZbWER4FQKszetUEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783962;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=AQ8a4aYB1Vm/Q2WHp43gKrT8X70Df+hpMUueNeE5wk8=;
	b=1vibhSlJLCc3CyR/jyC7EoSqIR2B7E3Xb7edQ+GJ6/rBrPo/dj3vvMRfAgmhLqh5mVxP
	 hV+gimW2NteJ66ZOgGj62rRyhaaNbR+C3U4nG80GSGx/pTdoDLf6daXZj+INnR5aaV1jf
	 XSLeEJSE6GThPX44H+wR33Zm6f151BHvs+NNxZZ7RceWb84JfbRt3MWQSl1lKx8ckPyb5
	 g1ap2hOWEhzW2JFxR8swFvOKGs1UEtfHowXR/x/eWu6wnBes3v1TNxlEXQK1u0caZqEyD
	 iwmAh+XoXAkKHMdEnGt2bquLlS7XaM1Uc58Rf/hlCKzqR+YcMAcQC9naFWujmrK3jHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iokpp.de;
	spf=none smtp.mailfrom=iokpp.de;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=mSLnc5HL;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="I/QAeJxo";
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.52
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F5F1606A31A;
	Sun, 20 Dec 2026 16:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F5F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=iokpp.de
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=iokpp.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=iokpp.de header.i=@iokpp.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=mSLnc5HL;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=I/QAeJxo
ARC-Seal: i=1; a=rsa-sha256; t=1797783941; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=NwTWBsoJrFo0epMGref8+cTHSomLLQH56eADT1uv7oqg4slOedpc+D04mZAOxf+7VG
    p9CpACb84G1xug2M4CwifotN3HHU3DPlRbyP1tz+aU9zBJDHJmCTgbq8v09mi2Oq4tfZ
    4r8tTc7oiJZ3pvtpb67Kb/ccB5gwtSSWrIIKM6TihNdUIYUN2Mv16uJoj9NH5DUMhNRa
    k73e7UxQVYIw1IFz6xeCpYYRHEKYIFoGAgxtdZZ+9EWUlRMP7WMefYCUfWjT0PEsGm77
    9gzjOyhb08UbD9HWbtotxmFqhj0Fo8SHqu2fl/wejZXCZ60x2mAQXhkmRbIei+5agpM1
    k2mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1797783941;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=AQ8a4aYB1Vm/Q2WHp43gKrT8X70Df+hpMUueNeE5wk8=;
    b=Ulm8McPMh+dK55BnhBLaAI8yVpKk98nRwez0ijIpjj55dD55IzBgoU3fhFu/0BsTKT
    rBEP6J0vH8D2IbVVgTxo1EIQjThzibQdSjgkp+hEPYPw4Amjpx714ehnFy504oaWJX9r
    fcBXgF/eMvhPFMxHlWC1thynid83AaIaiA31EE1fQpXkfmh1fVrLfiG7Ab9uIG2bQ6ku
    M8htc6lXQN8A3JHqwOCBrQtNFyCzU5r6g3c20jshnG9Du/G54nYIFro4jxtY9R83i40B
    721FkesOn+hLs3F6g7mJ8+Y51C2swt6Y6Ri+3jUDhUabU2ruWjcI1FWOeKB7iYM6vi3z
    6uFg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797783941;
    s=strato-dkim-0002; d=iokpp.de;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=AQ8a4aYB1Vm/Q2WHp43gKrT8X70Df+hpMUueNeE5wk8=;
    b=mSLnc5HL+LA31qQHrrDnR7UnyxpOY0bQr0sNLRb+IYMUL6rn7zlhdv3Q/Nyob+39x+
    KOyGs+hjnpxEjXy7EmHH7iKJSgx0vaxdbPzATEKCrGwy8N7maWm5Uyy4keE4bRndsoah
    n6f2RCprKWVUWooqREjlixdJH/cmlQGToftjOtd82q9NkAwf3RCEQQAECArSNvxuLUWn
    BlU1wAXr6qL5c0wvCevRKeD42Rq9JyWzTRM2JEkCuUteQSbrHwW9qP0BzTauBCusONA0
    s0bd024g27/D3XibIHqwdQAn6MnlNp8pvt53KDc5vHBV48Vcmia1+IivYfoZ9kr42uJP
    thWw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797783941;
    s=strato-dkim-0003; d=iokpp.de;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=AQ8a4aYB1Vm/Q2WHp43gKrT8X70Df+hpMUueNeE5wk8=;
    b=I/QAeJxosTbayZr9O0jEoDZcXCdRkk+HxdcQkvEw255/G3XvWdfM6qO5AxN9ZglBJE
    QBOwLK6kNtJgIUt4yrDw==
X-RZG-AUTH: ":LmkFe0i9dN8c2t4QQyGBB/NDXvjDB6pBSe9tgBDSDt0V0zNriHg+YfT0rGaWpI7m/dq8dRj1+IzZw0hPnsFuaHyDvw2xcw=="
Received: from p200300c5872607a09f98aef769425499.dip0.t-ipconnect.de
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id z831ad2BKGPenQ6
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sun, 20 Dec 2026 17:25:40 +0100 (CET)
Message-ID: <cc8e417fcc301c9c7d8fd507ca3c06ada35dab81.camel@iokpp.de>
Subject: Re: [PATCH v2] scsi: ufs: core: Clear clki->enabled on clock enable
 rollback
From: Bean Huo <beanhuo@iokpp.de>
To: jiangtianyou189@gmail.com, James.Bottomley@HansenPartnership.com, 
	mkp@kernel.org
Cc: beanhuo@micron.com, linux-kernel@vger.kernel.org, stanleyjhu@google.com,
  linux-scsi@vger.kernel.org, alim.akhtar@samsung.com, bvanassche@acm.org
Date: Sun, 20 Dec 2026 17:25:39 +0100
In-Reply-To: <20261218-ufshcd-clk-rollback-enabled-v2-1-0386b63a2954@gmail.com>
References: 
	<20261218-ufshcd-clk-rollback-enabled-v2-1-0386b63a2954@gmail.com>
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
User-Agent: Evolution 3.44.4-0ubuntu2.1 
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

The fix looks good to me.

Reviewed-by: Bean Huo <beanhuo@micron.com>
