{**
 * Copyright since 2007 PrestaShop SA and Contributors
 * PrestaShop is an International Registered Trademark & Property of PrestaShop SA
 *
 * NOTICE OF LICENSE
 *
 * This source file is subject to the Academic Free License 3.0 (AFL-3.0)
 * that is bundled with this package in the file LICENSE.md.
 * It is also available through the world-wide-web at this URL:
 * https://opensource.org/licenses/AFL-3.0
 * If you did not receive a copy of the license and are unable to
 * obtain it through the world-wide-web, please send an email
 * to license@prestashop.com so we can send you a copy immediately.
 *
 * DISCLAIMER
 *
 * Do not edit or add to this file if you wish to upgrade PrestaShop to newer
 * versions in the future. If you wish to customize PrestaShop for your
 * needs please refer to https://devdocs.prestashop.com/ for more information.
 *
 * @author    PrestaShop SA and Contributors <contact@prestashop.com>
 * @copyright Since 2007 PrestaShop SA and Contributors
 * @license   https://opensource.org/licenses/AFL-3.0 Academic Free License 3.0 (AFL-3.0)
 *}
<div id="quickview-modal-{$product.id}-{$product.id_product_attribute}" class="modal fade quickview" tabindex="-1" role="dialog" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered" role="document">
   <div class="modal-content">
     <div class="modal-header">
       <button type="button" class="close" data-dismiss="modal" aria-label="{l s='Close' d='Shop.Theme.Global'}">
         <span aria-hidden="true">&times;</span>
       </button>
     </div>
     <div class="modal-body">
      <div class="row">
        <div class="col-md-6 col-sm-6 hidden-xs-down">
          {block name='product_cover_thumbnails'}
            {include file='catalog/_partials/product-cover-thumbnails.tpl'}
          {/block}
          <div class="arrows js-arrows">
            <i class="material-icons arrow-up js-arrow-up">&#xE316;</i>
            <i class="material-icons arrow-down js-arrow-down">&#xE313;</i>
          </div>
        </div>
        <div class="col-md-6 col-sm-6">
        <p style="color: #2ed573; font-size: 16px; font-weight: bold; display: flex;"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" role="img" aria-label="Caixa de encomenda aberta">
          <path d="M4 11v7.5l8 3 8-3V11"/>
          <path d="M12 14v7.5"/>
          <path d="M4 11l8 3 8-3"/>
          <path d="M4 14.5l8 3 8-3"/>
          <path d="M4 11l8-3-2-4-8 3z"/>
          <path d="M12 8l8 3 2-4-8-3z"/>
        </svg> Em estoque</p>
          <a href="{$product.url}"><h1 class="h1">{$product.name}</h1></a>
          {block name='product_prices'}
            {include file='catalog/_partials/product-prices.tpl'}
          {/block}
          {if $product.has_discount}
            {assign var="valor_base" value=$product.price_amount}
          {else}
            {assign var="valor_base" value=$product.regular_price_amount}
          {/if}

          {if $valor_base > 0}
            {assign var="parcela" value=($valor_base / 6)}
            <p style="color:#2d3436">ou 6x de <strong>R$ {$parcela|number_format:2:",":"."}</strong><span style="color: #636e72"> sem juros</span></p>
          {/if}
          {block name='product_description_short'}
            <div id="product-description-short">{$product.description_short nofilter}</div>
          {/block}
          {block name='product_buy'}
            <div class="product-actions js-product-actions">
              <form action="{$urls.pages.cart}" method="post" id="add-to-cart-or-refresh">
                <input type="hidden" name="token" value="{$static_token}">
                <input type="hidden" name="id_product" value="{$product.id}" id="product_page_product_id">
                <input type="hidden" name="id_customization" value="{$product.id_customization}" id="product_customization_id" class="js-product-customization-id">
                {block name='product_variants'}
                  {include file='catalog/_partials/product-variants.tpl'}
                {/block}

                {block name='product_add_to_cart'}
                  {include file='catalog/_partials/product-add-to-cart.tpl'}
                {/block}

                {* Input to refresh product HTML removed, block kept for compatibility with themes *}
                {block name='product_refresh'}{/block}
            </form>
          </div>
        {/block}
        <section class="beneficios" aria-label="Benefícios da loja">
          <div class="beneficio">
            <svg viewBox="0 0 24 24" aria-hidden="true">
              <path d="M14 17V6a1 1 0 0 0-1-1H3a1 1 0 0 0-1 1v11h2"/>
              <path d="M14 8h4l3 3.5V17h-2"/>
              <circle cx="7" cy="17.5" r="2"/>
              <circle cx="17" cy="17.5" r="2"/>
              <path d="M9 17h6"/>
              <path d="M5 9h5M6 12h4"/>
            </svg>
            <div>
              <h5>Entrega Garantida</h5>
              <p>De Norte a Sul, de Leste a Oeste</p>
            </div>
          </div>
          <div class="beneficio">
            <svg viewBox="0 0 24 24" aria-hidden="true" >
              <path d="M12 2.5 4 5.5v6c0 5 3.4 8.6 8 10 4.6-1.4 8-5 8-10v-6l-8-3z"/>
              <path d="m8.5 12 2.5 2.5 4.5-5"/>
            </svg>
            <div>
              <h5>Compra segura</h5>
              <p>Seus dados protegidos</p>
            </div>
          </div>
        </section>
        </div>
      </div>
     </div>
     <div class="modal-footer">
        <div class="product-additional-info js-product-additional-info">
          {hook h='displayProductAdditionalInfo' product=$product}
        </div>
    </div>
   </div>
 </div>
</div>

<style>

.beneficios {
    display: flex;
    align-items: center;
    justify-content: space-between;
    max-width: 480px;
    margin: 0 auto;
    padding: 10px 0;
  }

  .beneficio {
    flex: 1;
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 0 18px;
  }

  .beneficio:first-child { padding-left: 0; }
  .beneficio:last-child  { padding-right: 0; }

  .beneficio + .beneficio {
    border-left: 1px solid #e5e7eb;
  }

  .beneficio svg {
    flex-shrink: 0;
    width: 34px;
    height: 34px;
    stroke: #1f2937;
    fill: none;
    stroke-width: 1.8;
    stroke-linecap: round;
    stroke-linejoin: round;
  }

  .beneficio h3 {
    font-size: 12px;
    font-weight: 600;
    color: #1f2937;
    line-height: 1.3;
  }

  .beneficio p {
    font-size: 12px;
    color: #6b7a99;
    line-height: 1.4;
    margin-top: 2px;
  }
</style>