Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E035606A325
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 09:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f72j8zx1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdw7t2Cykz3cHS;
	Tue, 01 Dec 2026 20:09:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796116186;
	cv=none; b=IrL29szaJVMKhh7G8TrMgLFvjiHbEJvuEN7lPXPiGPjvh3f3VzwqdQctrmttm1QQoKQPKURBBdnb5CiyyUxC0heA5qJjwcOHsQqEFdZ7U1rij2Rjd+5hWp0WnNMoPEQwMSB1T9s3GN0cblbh0VPS0oZypeLAorfL7OXxpZLuALFJI4Cq5SU5LE7MN4edXXLuJfkLLV+tUFH57Y2D2v8uTnjhXjXKnOXXWo/z11kNb+6RzgUIyBp/oIuvcUMU2qIkJpAtfernhKQ9mHi04si87bAGjYHgrvKtPdQi80t8U5cG+Rc74IsrzzASiCbH1G9zRPFyFEo1C3fINYUmCqhjDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796116186; c=relaxed/relaxed;
	bh=++WCVuJnXNYhhDqbxZZZ/keKheQ2acOS0oQziX9Jrkw=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=DRNjWPR/8HyjEC/QY/xv562uLpNQcxpEvWAQdy7Fde7UGz6w4j6C7P+nLHmjAk1LbGYJ7gHMJYGef64M1wYgFx2ABOcWFoIneTMFBZXmTgiNCEdUVj4X1am395unO4r+/KhmTOyzZLLM9zUAqjWpXxwniz1cdRHJpetxXJqXV5ZIHcOFmE2FNax4ld8RnaJRR53wL3Sa1KR6G8+F5SFmmXvfCK9+smf+qnJQLD86JUnIIUkrxvqG+dLe3NEJZUUGbvXuckoK6UJ/oEqOS/Ep4dQGhKxR5wc0gLLkSX4KkFj+o4K5tWOsc8Jox6JxPW1lLn2OQ58KplXmUz1cLNCgmA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f72j8zx1; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=johan@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f72j8zx1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=johan@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdw7s3WMcz3cDt
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 20:09:45 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4B0FF43D22;
	Tue,  1 Dec 2026 09:09:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3AA61F00898;
	Tue,  1 Dec 2026 09:09:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796116180;
	bh=++WCVuJnXNYhhDqbxZZZ/keKheQ2acOS0oQziX9Jrkw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f72j8zx1MyxeTZAxgtOqYdcdvmcKkTLltNqspTlGFylmNLW8sLozXeE9DdLj/FoH6
	 gnyfLjno5O3OrY2UKrbmUBkqe41wCUhVamSNxGTo02eN5dYzn8hWFLOF5dVKPJ78OM
	 3QCWJRUXqvTi1X+LaHeOIhbEcHVS4f3hm70JOhBFok6W7aFVmVCe/MxMB/khAj31xA
	 RSQbEXdKtY48/1gYVtH/0+eKXinmKHmWo6cuU43YG7VJkbzV0coEJElVWDqwMu73w5
	 3O6yQfjl12qEkzROOcLnabBuQBkK6cUd3GPNSdiL0HiPjF9NAAdd/iVAv3Jsh54jrO
	 42bJXCSvvP4eQ==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xYJrm-00000003ue5-1MD1;
	Tue, 01 Dec 2026 10:09:38 +0100
Date: Tue, 1 Dec 2026 10:09:38 +0100
From: Johan Hovold <johan@kernel.org>
To: Manuel <naranjo.manuel@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>, linux-usb@vger.kernel.org,
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	linux-mips@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 0/2] Remove obsolete AIRcable USB serial driver
Message-ID: <aw6O0uxqk6jC4TK4@hovoldconsulting.com>
References: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
 <aw1NUZlvl3cQdsfJ@hovoldconsulting.com>
 <CAE+Q+yncTc-9wppuu-vzYUWKFFx+SB9syEbB6hkm9uXyt-hy2A@mail.gmail.com>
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
In-Reply-To: <CAE+Q+yncTc-9wppuu-vzYUWKFFx+SB9syEbB6hkm9uXyt-hy2A@mail.gmail.com>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:44:21AM +0100, Manuel wrote:

> Because I was part of the company back then and it wasn't a sales success,
> it was used pretty much by us and a few other people who were not really
> Linux people.
> 
> I'm fine with it staying in the kernel as long as it doesn't create any
> maintenance work for you.

Ok, thanks for the details. I think we can keep it for now, but it's
good to know this in case anything changes.

Johan

