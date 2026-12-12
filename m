Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B47C2606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 13:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHrTNxSO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmml01RrCz3c3g;
	Sun, 13 Dec 2026 00:00:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797080428;
	cv=none; b=Mpwx1eplIlkMO7tV+s66epNkhdJWqXLnlp/cBsO4VXYBLH163qYZhV0xuvAArXHs7gcpVcKUyB7gDI+LN/WSKQGGexYYzZVdM/hQh9Jcctz3t7m++FpGxAD89QNva7XsBk23Hv9XRETKM+IG8VCmdh4QYa5UME9zM5i7KZC9kPudH9rhY+OuZJp4ozBprTPJFQ5Q0eFudUVh1D3BoQXH71/9kgCHUVO+vbawhXe9EceTAr8yy1t1DaQli337Bj2tbBqK/G9HYE3ZSWpvQqwJlhw1bg6svaB9KTMqJiw/hwCp9B1Uhn+ecVsBubymCnrhKndMyMNQ19GXA1mejHm8xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797080428; c=relaxed/relaxed;
	bh=J0UhcE6kpFwwn/ThoRXNTlvIq2OaEuaWba4d3vd6P1M=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=ozKR/84R/LbZ43f+gGHZFfkgQNJkO2+2eRkhmDEn7kv3EY4dAXX3opK0K1BZBdf9kRvh+kMjKz2332G6vj8dTnsAPwCQAEmoLX0HkssV+mU+Fa+j0W7yZPUM78ZF6C2684EtTZWRheZr/5rZoqH5YriAKS689CiRVGdpEDO8sEnt327Na0g54jmUJrRDGtbk1Hqw8F5HUuC5uoeTTze7mVMMKVslmKvr02ZvJUkAcJXmqeVp2azqezPG1JBfuWHEaoZ73DSDe85EBPrfcj822PRIpZY19mk/KgsDhwDTnIWeWHBBZcOFkUZLb4t+yP3e75Ucxw+b66jGCngqc8d32Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHrTNxSO; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHrTNxSO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmmkz06qRz3c1C
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 00:00:26 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6848060E0F;
	Sat, 12 Dec 2026 13:00:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB8321F00936;
	Sat, 12 Dec 2026 13:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797080422;
	bh=J0UhcE6kpFwwn/ThoRXNTlvIq2OaEuaWba4d3vd6P1M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZHrTNxSO35nOff+vVoVDGsYRY067SFEmXhu0LmSNmqz+YR6ESQ3BKtiFm78LVPmqP
	 EFOfA5PHOiaf5SsSKnfPQAJJ/PhHXXDCK1kdNVuTFNjdxDuzoY/O96iWMcJRoi59Sz
	 1WCconMq2Scdl1JMvWet88n4KQzujJOJtQrhDWzSykz8QuW5RQ8YNcJMkXWvMgqMn5
	 QxPImh/AMxZioaOHBFgfcqarUEi1SUcrpcMQgOt+ioWOfc141yp+vUgtowosm/o07J
	 LM86VWX7uGp8SPSai5LDPd3ZLMAjA3ma1Da2dF9N9AgqHQSCfMmjv5eeg1eVhGGIpI
	 gmh4LdD80kIFA==
Date: Sat, 12 Dec 2026 14:00:15 +0100
From: Thorsten Blum <blum@kernel.org>
To: Tarun Sahu <tarunsahu@google.com>
Cc: Russell King <linux@armlinux.org.uk>,
	Geoff Levand <geoff@infradead.org>,
	Masakazu Mokuno <mokuno@sm.sony.co.jp>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Mackerras <paulus@ozlabs.org>, helgaas@kernel.org,
	Nicholas Piggin <npiggin@gmail.com>, sourabhjain@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4 3/3] powerpc/ps3: use put_device() on
 device_register() failure in ps3_system_bus_device_register
Message-ID: <ax1FXzrm09qRBKzU@kernel.org>
References: <20260904171610.3342398-1-tarunsahu@google.com>
 <20260904171610.3342398-4-tarunsahu@google.com>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260904171610.3342398-4-tarunsahu@google.com>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Sep 04, 2026 at 05:16:09PM +0000, Tarun Sahu wrote:
> As per the kernel documentation of device_register() function, it is
> important to call put_device even if device_register returns an error.
> 
> To follow this guidelines and properly release the resources after
> device_register() failure, call put_device() instead of kfree()
> 
> Also there are in-function-defined struct layout which make struct device
> (core) to be child of layout-child's member (layout.dev.core). Also
> definition of struct layout is not unique across functions in the driver.
> To be able to free struct layout's dynamic allocation via put_device we
> need to make sure that the core's release function must call the free
> on parent of core and the parent must be at the location 0 of the struct
> layout which will inherently free struct layout. This is to not
> complicate the code and keep it as it currently implemented. To check
> the location of parent at 0 of struct layout, I have added BUILD_BUG_ON.
> 
> Fixes: d4ad304841a9 ("powerpc/ps3: Fix memory leak in device init")
> Reviewed-by: Sourabh Jain <sourabhjain@linux.ibm.com>
> Signed-off-by: Tarun Sahu <tarunsahu@google.com>
> ---
>  arch/powerpc/platforms/ps3/device-init.c | 83 ++++++++++++++----------
>  arch/powerpc/platforms/ps3/system-bus.c  |  2 +
>  2 files changed, 52 insertions(+), 33 deletions(-)

LGTM

Reviewed-by: Thorsten Blum <blum@kernel.org>

Thanks,
Thorsten

