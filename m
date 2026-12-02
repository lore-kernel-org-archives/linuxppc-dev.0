Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41149606A322
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 11:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkfWhxQP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfbYg6Psqz2xPb;
	Wed, 02 Dec 2026 22:45:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796211959;
	cv=none; b=D2B/7Mm/eUgGTgQ1D37n+fs3Nq6+LrvY7Et9lcQSNJMU1Lcu+ToqtD7F7Fs8eDfmGb1F0THsuz1fSQjVq41YQBG2WpfNwArb2tZHU3iSi08Ap8nltQ/+qsgkezi8rdNtPf0pqOGvGNUiPyxDK0HFaTCcCkoxDlKals39CQjO+rikxbUQYFTMzGAvS44Dl5MbA18QyEUqyJY2UblpLQ/CzSBiIwfqGrPHUPA2mEnyhYx6VIl2Ul+66Kg9nicdGmnSeBc9uvjwGfPi3ulg6/3GNN3URnA1f3ZQNYfI3ZaJPkTpm2+pELhR1h6Xo7mAj2CcaAxffNbBtsF6uq7bE5TwOw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796211959; c=relaxed/relaxed;
	bh=3kKyelT8Iic+USmLCpYxXUQohpsnv6YY9rRcpMnNsPw=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=LJ79XJ4M82cJ08J/JwAp/SNFkQd2vK3jIXuGxjqaQ78NRirfP2BniNHXcvxAqhHDf12qkkj5F3vCSMnIoE0gasuxuywMaZxIBkYD1s6XBhW/T70JYOw1vkPIY0IK8c3OZCctz3pF04bdKdcQaM4lZHbnO8qUs6uDZEbwOMjXwF1aUbyXgtJeQ9bqkC18RgfyutdxZdi0Wt7+Jefc+qGvUOoprn8UCBv2PEJyA3jRQCwn9+aX1WgUYB6+o9dkxbOLb6NOhFDNnQjRwQ0DflKRABJqKdIu8FPwieXJGGXFpV6Ki2kvZRm/O8ZJ4RrU79442V4P8Hd+4yORzevfH9S5Bw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkfWhxQP; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ljs@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkfWhxQP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ljs@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfbYf74n5z2xNC;
	Wed, 02 Dec 2026 22:45:58 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 767CF6277C;
	Wed,  2 Dec 2026 11:45:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29FB61F00896;
	Wed,  2 Dec 2026 11:45:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211956;
	bh=3kKyelT8Iic+USmLCpYxXUQohpsnv6YY9rRcpMnNsPw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fkfWhxQP0yio8lCunj1VLXR76A2hmLCicueloO37EzysdCZEjHhdgXcFuFlD/qwDJ
	 GkCR/+RgjJS0Sw8QX4uvwN9jwYmDGL4hKXnKfmDPCSYlqawYF+2XBW3U/MzvPvJxCo
	 hJYCQuDR4+LwlKWIdFpFaxgRX82Nklmuj26/wTZW8DF1IEvy53ldipB0QuXXLDzPlJ
	 7+9oVS7tSmHqMuf2D/mL2WWlgNIecEYTxR8OMYh7CnuVxyFYaBPNlALODHdiyHqKNb
	 4fY/1lRdJ8iM/9Cs14xbFrfil1NAymzT54Ee0EHFvbn0L+xAMJH1N/iJVA9oJxzuNU
	 AVT9VC5FZAS0w==
Date: Wed, 2 Dec 2026 11:45:40 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Paul Moore <paul@paul-moore.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>, 
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang Zhang <haiyangz@microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, Jan Kara <jack@suse.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, Ondrej =?utf-8?B?TW9zbsOhxI1law==?= <omosnacek@gmail.com>, 
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, 
	Sumit Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran <richardcochran@gmail.com>, 
	David Woodhouse <dwmw2@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org, 
	linux-hyperv@vger.kernel.org, virtualization@lists.linux.dev, linux-sgx@vger.kernel.org, 
	selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, 
	netdev@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
Message-ID: <axAEv-44Uw5tOsBE@gremlin>
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org>
 <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
 <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 10:53:18PM -0500, Paul Moore wrote:
> On Tue, Nov 24, 2026 at 9:04 AM Lorenzo Stoakes (ARM) <ljs@kernel.org> wrote:
> >
> > Move from the deprecated mmap hook to the new mmap_prepare hook for the
> > policy and status files.
> >
> > The policy file only sets VMA flags and operations. The status file remaps
> > a single page, so use the PFN remap mmap action to do so.
> >
> > Acked-by: Paul Moore <paul@paul-moore.com>
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > ---
> >  security/selinux/selinuxfs.c | 24 +++++++++++-------------
> >  1 file changed, 11 insertions(+), 13 deletions(-)
>
> Similar to the vma_flags_t patch, I didn't see this get picked up so I
> just merged it into the selinux/dev branch.  If you are merging this
> via another route let me know so I can drop it.

Andrew's taken it, but I guess similar to vma_flags_t stuff he can drop it so
you can keep this in your tree?

Andrew?

--
Cheers, Lorenzo

