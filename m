Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7593D607E9CD
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlB4qu4q
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnvTr2vH0z3c6b;
	Mon, 14 Dec 2026 20:08:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797239280;
	cv=none; b=b1lX+b7/SguldOsotsMZI3zJdyEJiouitJdoEupNdUYmypLQs5flQl88G5MF6EhPtlwOn6Ni35Vak896Iythcpr+P7vhSjGmxddbw0N1Q+AXtnCJUN++QAbjlqsIexxDMv20vLEQs873WvlgPSzhoKeErgQSQe3hRHXQ7AIxvKu+pLYCFHlLXai6hMkeu1noEYk7xK1Z1oKKqfG4VLhbBm2Swj2owdAg6rZsftqRUCrfKYZTSpJZoTIKmjFWRSHn+4Vth30jfqcxHAcoM+cFhU+fzqM6wZf8CglpfIiTWL5PHVrZQqsD/yKbYzTcjdDWAaIdIhh74jFjCRPvxYVPsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797239280; c=relaxed/relaxed;
	bh=tQIcLfwXuSlpjOO8SsVlnaIRatzbBZSWt/b9BQL8/TA=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=AktqGxteXicGBGDAB0Up/kK9vRMlth+sJdSGGUcyc9UzE24zRWS7N7DFMxSQS442CIfz0ksKYGQCN/+3RAivQYhdZXPhPPxbig+BwRziyM1D55trMOc6565IK9QUe/7ivGWW3FnSUEHKr7ikBE6jwZ+tzdnFi+F8ECl4b2/7iXnMZN9Lw58nFjhJYIWVAyPk7deagQKC/XO+3gHvYRgiu07l+Z5xKjpWHkJ9t4cZkaNlzBKlTipAs+7P8ZmGkVikNDCtZ80298N2GWeOuyOoyvbdXmU43hRxPzmnYpydUd0WUPFEdZ9vp6AL2JfHyTj4H63R0X621HleYL+atzfZrw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlB4qu4q; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlB4qu4q;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnvTq1RHZz3c5N
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 20:07:58 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 47CCA452A2;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 838531F01801;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239276;
	bh=tQIcLfwXuSlpjOO8SsVlnaIRatzbBZSWt/b9BQL8/TA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OlB4qu4qZ6g49f/G59SuX7bSClWfYaXltx/gfIEzBc/o4x1TlCSGm7TVTpeWUpCTm
	 /YP3A4ldRXdL73kw+FbJHHAa/kYk8XDcHFTd06pF6dAytUKkT0H8yTIHGuRVIhH7sz
	 WcCXDbf0Bdr+q5Ylr+O6EthI5VpeC7dWtqsJL4g21U9i3BNMW4hohFpQL56JTt6ZXa
	 FvqQEYu7CzbbRUK+mLDUGpyb8PLf+QYxZmSXb4QwuF3uFZmd1MmvPb+rLtjvmN9YCo
	 1lSgAg1/7J2griKL1AXp/hS4zPElanNcx6TmS0eAzj43IQH4s2uwtb+vFkgwVe6zt9
	 766BY6o5nVQaQ==
Date: Mon, 14 Dec 2026 10:07:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Jochen Friedrich <jochen@scram.de>, stable@vger.kernel.org, 
	linux-i2c@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	Andi Shyti <andi.shyti@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] i2c: cpm: request the IRQ after mapping the registers
Message-ID: <20261214-dolphin-of-subtle-glee-04135d@quoll>
References: <20261213-b182-v2-v2-1-3567d531b3d9@stu.pku.edu.cn>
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
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-b182-v2-v2-1-3567d531b3d9@stu.pku.edu.cn>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 13 Dec 2026 16:21:25 +0800, Yuanfu Xie wrote:
> cpm_i2c_setup() enables the interrupt before cpm->i2c_reg is assigned,
> and the handler dereferences that pointer.  Move request_irq() after
> the register setup.
> 
> Fixes: 61045dbe9d8d ("i2c: Add support for I2C bus on Freescale CPM1/CPM2 controllers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Request the I2C interrupt after the register mappings are initialized.
> ---
>  drivers/i2c/busses/i2c-cpm.c | 23 +++++++++--------------
>  1 file changed, 9 insertions(+), 14 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof





