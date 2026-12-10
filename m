Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891116;
	b=CfaZtuc/LnpkaNY4h8/zxqKzGk5IIgMRZyi+CekEcQg0Z2cI4iLDAokvAf0QcWHx8upd
	 AaI7aApvvuq0mnE2gHsS/4POyPvotQIBB0KweYg3IMSYIsd/4bZ0qAjEaWXSF8+cnvHDE
	 JB5NPnciBXmDyhpYCsvI2J8wE+dOH1ONCvmRKU5RKhRtWvNpJM9FVqt6QkSNxEWQR0yq9
	 VHGmVN2Zc28EsQ7GFeRqYmw8Qd1fczNVIoBPjBN1vVdWgepp6++fNq0hndnCLpQk520bK
	 DhGUmfBNwPhV4XZ6zVC/Ki/umOGSPwiY+XqBzze/dnGIkY920vISVutrwLCo10QNJWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891116;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Q692X+WjA7RAM4V/cOa0pdPn4BzDGQ15w5y1mYX6VCk=;
	b=SBRKL6rQYbs7+i63/RahOlmJTaXv+fMPVyHH2BMGDTLJSrnutXt3fLlpr7kLEz8HTLV5
	 sESnRq9jbaafPdd1yqgFtGkE8f89XJEennfbZD5yamj2xjCoV4E02VO/Yc3cAxSdr+lKK
	 Fq8rX/b67atzANEXvGmGng2c8/PFAKLi0/cJTyvoGxoWETsi6DdERR1/CeCcNBTbfGs19
	 7XMQ+6feOFH+pPV24L8tHKoDg1Xzc/l1qyglmy14wUVLv87aG0H6qIZ1oOIRZlp3JbcL9
	 s52a6bPkMiVmY9kwfLpmunTXwpcg4t69WCR8BM4JjNvpQwum6b7c0x+YpezH2hj7waQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oN15Dxrv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 404DE606A32E;
	Thu, 10 Dec 2026 08:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oN15Dxrv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4420B1F0092B;
	Thu, 10 Dec 2026 08:25:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891116;
	bh=Q692X+WjA7RAM4V/cOa0pdPn4BzDGQ15w5y1mYX6VCk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oN15DxrvIMpAWN6BQoE2HJctaLtf6HZ3xmrFYcJ09hJm8yZACZNpb+HWaQnTWageD
	 Iw+9TXIqv9L2uz//7qPQ6/BGPgs8XiZHSjSs0E2U0VgepDvtkmjCk7h57o4sDTlqiO
	 P9ig6RTLkDbD5KRMnZk3gZUXvItAUaJd6l4vOcFS5oNX2bHAb+iKqr0AMKwW4Uz/fN
	 Np4WlJZMSVMI9xsCU6tsbbm9hoMJf9jl2Zw9ZmHNKclXWJ6Hjri11wZBJLVe5VSlSE
	 qJsWLE2NBkgkUYE1pmRfvurNJvvjNLKEtR2DLVztszym/qz5Ci2GEM3b8l90IxKxkB
	 04l3dwA08oifA==
Date: Thu, 10 Dec 2026 09:25:12 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, 
	Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH v3] scsi: ufs: dt-bindings: Add compatible for Seca
 SA8787P UFS Host Controller
Message-ID: <20261210-defiant-brawny-spider-beb36c@quoll>
References: <d661a40b986e72a675a5315a7adec299833dca49.1796843892.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <d661a40b986e72a675a5315a7adec299833dca49.1796843892.git.yadu.mg@oss.qualcomm.com>

On Thu, Dec 10, 2026 at 12:48:12AM +0530, Yadu M G wrote:
> Document the UFS host controller on the Qualcomm Seca SoC when its
> resources are managed by firmware. As on SA8255P, the platform firmware

Your commit msg from I2C was easier to understand. You speak here only
about Seca, but this is not exactly Seca but some specific model of that
SoC with different firmware.

Just use the description from I2C patch.

Best regards,
Krzysztof

