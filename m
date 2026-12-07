Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA20606A33C
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 18:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZkegEzTh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjrY366fFz2y2T;
	Tue, 08 Dec 2026 05:41:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::434"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796668903;
	cv=none; b=aNGfo4+r6YNR6yO/h+qIcBJCW4hFiVMHa1LytjyfpKVeR/HdK2dqaG03CnBu0rlkyqNnO1GiCUwo7b2VJT3CzTADXP94fxvv8IofgQJOkfyqZ1f1gb2m12lGWF5VR0ptH1nEMffGiMof9jECqA61PA1D7ON/v7Ci/mBMXXHkL+YCcMmfDFujW3tZJDhYig287gPsUFn6tiKL6qf84IfxZ/dEI3mhk06goALQEylgGF/ygR+tpA+Kk0bQYd6mW/KauVzyUiLd4qGlj9FQeH3s6REIHNSFU1BJB+nxg2xA3HBYu1z52wQIgYahLaEayI1Hq7ghXhN9cZrOOXTC23SlMA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796668903; c=relaxed/relaxed;
	bh=B4y02iVM+5sTJd5vB3pcgE0ycsv7+tyfE9hz92as3qY=;
	h=Mime-Version:Content-Type:Date:Message-Id:To:Cc:Subject:From:
	 References:In-Reply-To; b=PN0az0IWwRwYfiJoO0NG5q33kaVvLQwClWyE2oSpaaXrAsXmncq5VL6G4D37u2R2YkFuFXJepdRo3x4qn7g1KjmB3LgZBToDIC6xyc3sVLHfe/VLeUZlJ5vrLgLVuY+xmOwX/ksVHQCkGVMOsKzLvaH3glCnCEvyn7qhFJNNFGYAIX718mgvEhyougfsBWdS+Ecbb68D3opZF+ZdJSK3wcIu5NiUdaPGaNhRE3p3QbscctGRsZqqX1gdNfwshrR0HgEpAdIvTlmWWmeQBOEykbNulFMPOsunaQUijyHlp9rWkcc5eJjcq1ZP6L3kcC9I7oVhitDUWj56WCYSVHVfZw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZkegEzTh; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::434; helo=mail-pf1-x434.google.com; envelope-from=dmatlack@google.com; receiver=lists.ozlabs.org) smtp.mailfrom=google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZkegEzTh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=google.com (client-ip=2607:f8b0:4864:20::434; helo=mail-pf1-x434.google.com; envelope-from=dmatlack@google.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x434.google.com (mail-pf1-x434.google.com [IPv6:2607:f8b0:4864:20::434])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjrY234F8z2xlh
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 05:41:41 +1100 (AEDT)
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so818244b3a.2
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 10:41:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796668899; x=1797273699; darn=lists.ozlabs.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=B4y02iVM+5sTJd5vB3pcgE0ycsv7+tyfE9hz92as3qY=;
        b=ZkegEzTh4Doa7XciZbEZD5iHiblZh+1BAWR7CYBcPcNccmOU4UT5B6y+BSF/FzZ/61
         H6B/AM2gvsXnMbZRYS/1wSiS1dQAx3OcYBzm3Hp9/w/713RfkOQpqYi7tpydpIvt/nAh
         tWOrgZRWr00rdxpckx86/S0VXbEPfMvIBPzJpeq7hdfTy/fDD67PeIC0+j6i5rMOY2Pc
         HJg6Pe7wvlcrwrRPy5l6pqeIkx2+xjfmb/zv6UmLEaELlR/YIjwMAz3JdhfYmh9FQ+4i
         BQ/Ns2DbxWej/G2KkCGGfgwqhFL+q7NHnR3ecUkwmlvXjzuHg1bmRhtlnZYnXyANA0Op
         wdug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668899; x=1797273699;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4y02iVM+5sTJd5vB3pcgE0ycsv7+tyfE9hz92as3qY=;
        b=Zi33mJS6ncPzSbTxw8Yq711gJwglEPicMSDc1b9BJ1ps1miCKtB+eaARydZbXssHrV
         2yIc2AACNHRvUCED7BODN+nFKYq/C+CZmeQoi3buFXI3Dpl3x9HEBCg++pfYHnZbR+hr
         MkAZhkDkL+5paVH0kMfkuKETCRKjdvVzBrPFZzhTFjxLEALnOELXu48H6yuWD4JZ0RM3
         58fzJKEpRtC+ZKA/DCzL2hKE57IeT3Ht0OWRuGKHQmO6STT4rzi1N8Hk2A6VFrXU0Em3
         JZstjHD2Ky8ZPCh5HhAcVQf6nZzANC5UQ9y5KqHW/kjIIorwSK8cKkkYdLDzXwmv4/Q3
         Dm0g==
X-Forwarded-Encrypted: i=1; AL+hErFKEFdkDWqqdA0TsT+wSvsc1OcmS+bfdFnwlsVfE3uGzsKkHGffBhWYMdy95H0S8wV2msYTXdhwbX+CEjc=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEXlvY88WWksgQt1yYFL0O7SZOJ+HortIoV56y1ddV+22pwyzZq
	bplpVjfDXDb8vmwbVUS7Q4vB5YTZT3HrduX9Yaxf0Sha//5E8JxkteN1kpxxWm4zXg==
X-Gm-Gg: AZFdTZfE+k0JExr0oFs3bUad04HlwqOKptCvFI1Ondr8W9HtdrdN5gI3bo2h0+4Egtm
	lWP6eycUmIt8vTmFG2kXiIHhf7wJNfqot+9e1Y+tRzAAcsEUluoc0/5kKyiKGDJpLxQ06ZRXBHe
	0U+ZlffZDlZg8GuhlyxImmZ0P2Vj0atXYIC0+AT1EufSxTmDYVSHyoCIQEZzJ7NDj9sPflnSDd8
	h76grtcxn55phVimE+scbRSFiBzIbNpJqeMJELenI/T7te+OdhJhyL1BPZEqJ3AKNBH9EUq3I9F
	SzSJgPnjvXTd0FwwWWjpSfcxqKDDt9DNPvdQjIhcS5sME+HMHgOq5bzfnzhdSr/tOaKMv6mGsZY
	gaaDO8/SlSQQFQ7zIa4bRDAvDgHR1Ubar0aEcfWjkgxAibm2Dgcz/eKLBpqFlh/4DHvq9DtX4uo
	LPGJ0pCAEVShW8jXPKMB1T8lcWF5XSoRxUgfDrf1wakPUnbH4xPBeeLw0cTLwxUpqMFT9THkpeJ
	bbRiqbItb3ZOOVd9QUA86PuEUToEqZdKDMq+B1E6ldn6hXxLcDeHALb4etidENCY3kVGgb1FvQT
	W9uD8z/kE06+W6muM8XoMtqHcse319lEnUH1JsDR/0hB5rbxgdI3AL3Xme+sbgU8
X-Received: by 2002:a17:90b:560e:b0:3b0:a757:e372 with SMTP id 98e67ed59e1d1-3b5e068db22mr10289026a91.47.1796668898533;
        Mon, 07 Dec 2026 10:41:38 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bde0d4dsm406715a91.14.2026.12.07.10.41.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:41:37 -0800 (PST)
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 10:41:35 -0800
Message-Id: <DNEPYWARLRC9.UNUN3Z0Y9OQD@google.com>
To: "Lukas Wunner" <lukas@wunner.de>, "David Matlack" <dmatlack@google.com>
Cc: <kexec@lists.infradead.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-pci@vger.kernel.org>, <linuxppc-dev@lists.ozlabs.org>, "Alexander
 Graf" <graf@amazon.com>, "Alex Williamson" <alex@shazbot.org>, "Bjorn
 Helgaas" <bhelgaas@google.com>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Jonathan Corbet" <corbet@lwn.net>, "Josh Hilke" <jrhilke@google.com>,
 "Mahesh J Salgaonkar" <mahesh@linux.ibm.com>, "Mike Rapoport"
 <rppt@kernel.org>, "Oliver O'Halloran" <oohall@gmail.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <skhan@linuxfoundation.org>, "Vipin Sharma"
 <vipinsh@google.com>
Subject: Re: [PATCH v2 01/17] PCI/DPC: Allocate the DPC save buffer during
 device setup
From: "David Matlack" <dmatlack@google.com>
X-Mailer: aerc 0.21.0
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-2-dmatlack@google.com> <axKnTqO7TXbMx43H@wunner.de>
 <DNCBFUE7MLMO.3UIPJ2Q4IDPXT@google.com> <axPPWzneNOTaBbiA@wunner.de>
In-Reply-To: <axPPWzneNOTaBbiA@wunner.de>
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat Dec 5, 2026 at 12:46 AM PST, Lukas Wunner wrote:
> On Fri, Dec 04, 2026 at 02:53:07PM -0800, David Matlack wrote:
>> My plan is to keep reserving DPC Control in pci_dpc_init()
>
> I'd be fine with that.  An alternative approach would be to allow
> multiple calls to pci_saved_caps_finalize() and have it reallocate
> the buffer if necessary.

I'd prefer to keep a single finalize. Eventually I'd like to fail
creating the pci_dev if allocating the saved state fails, so that no
code has to handle the saved state sometimes not being there. That's
much easier if every allocation happens early during device setup, and
allowing later finalizes would make it harder.

>> and have
>> pci_restore_dpc_state() skip the write unless the kernel owns DPC, via a
>> flag set in dpc_probe() and cleared in dpc_remove(). That keeps today's
>> behavior of restoring DPC Control only after the DPC service has bound
>> to the port.
>
> We've changed this cycle how the kernel decides whether to instantiate
> a DPC port service:  The check at the top of dpc_probe() is gone.
> There's now only a check in get_port_device_capability() and it's very
> small:
>
> 	if (pci_find_ext_capability(dev, PCI_EXT_CAP_ID_DPC) &&
> 	    host->native_dpc)
> 		services |=3D PCIE_PORT_SERVICE_DPC;
>
> So you don't need a new flag.  You can just check for "pdev->dpc_cap &&
> pci_find_host_bridge(pdev->bus)->native_dpc".
>
> Those changes are queued on the pci/aer branch:
>
> https://web.git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git/log/?h=3D=
aer

Nice, that's much simpler than a flag, thanks.

>> The one difference is that pci_save_state() would read DPC Control on
>> every port with a DPC capability, since saving reads every reserved
>> register. My understanding is that a read doesn't count as modifying the
>> capability, but I could gate the save on the same flag if you'd prefer.
>
> Either way is fine, but perhaps checking the flag is more consistent
> since you have to check it in pci_restore_state() as well.

At the end of the series, the saving becomes dead simple: one pass that
reads every reserved DWORD. I'd prefer to keep it that way without any
per-capability logic if possible.

But since native_dpc is set when the host bridge is created, before any
devices below it are enumerated, I think I can get the consistency you
want by applying the check at reservation time instead. pci_dpc_init()
would reserve DPC Control only if the host bridge has native_dpc set.
Then the register is neither saved nor restored on ports where firmware
kept control of DPC, and save and restore need no DPC-specific checks at
all.

